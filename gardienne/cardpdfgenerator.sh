#!/bin/bash

# Script de génération de cartes A5 en PDF A4 recto-verso
# Usage: ./card_printer.sh <répertoire> [dpi]

# Configuration par défaut
DPI_DEFAULT=300
TEMP_DIR="/tmp/card_generation_$$"

# Fonction de nettoyage
cleanup() {
    if [ -d "$TEMP_DIR" ]; then
        rm -rf "$TEMP_DIR"
    fi
}

# Piège pour nettoyer en cas d'interruption
trap cleanup EXIT

# Vérification des paramètres
if [ $# -eq 0 ]; then
    echo "Usage: $0 <répertoire> [dpi]"
    echo "Exemple: $0 /chemin/vers/cartes 300"
    echo ""
    echo "Le script recherche les fichiers avec les conventions de nommage :"
    echo "  - *-front.svg et *-back.svg"
    echo "  - ou *-recto.svg et *-verso.svg"
    echo "  - ou front-*.svg et back-*.svg"
    exit 1
fi

REPERTOIRE="$1"
DPI="${2:-$DPI_DEFAULT}"

# Vérifications préliminaires
if [ ! -d "$REPERTOIRE" ]; then
    echo "Erreur: Le répertoire '$REPERTOIRE' n'existe pas."
    exit 1
fi

# Vérification des outils nécessaires
for tool in inkscape convert montage; do
    if ! command -v "$tool" &> /dev/null; then
        echo "Erreur: $tool n'est pas installé."
        echo "Installez ImageMagick (convert, montage) et Inkscape"
        exit 1
    fi
done

echo "Génération de cartes A5 en PDF A4 paysage recto-verso"
echo "Répertoire source: $REPERTOIRE"
echo "DPI: $DPI"
echo "=============================================="

# Créer le répertoire temporaire
mkdir -p "$TEMP_DIR"/{fronts,backs,pages}

# Variables de comptage
compteur_cartes=0
compteur_erreurs=0

# Fonction pour identifier les paires de cartes
identifier_paires() {
    declare -A paires
    
    # Recherche des différents patterns de nommage avec tirets
    for fichier in "$REPERTOIRE"/*.svg; do
        [ ! -e "$fichier" ] && continue
        
        nom_base=$(basename "$fichier" .svg)
        
        # Pattern: *-front.svg / *-back.svg
        if [[ "$nom_base" == *-front ]]; then
            carte="${nom_base%-front}"
            if [ -f "$REPERTOIRE/${carte}-back.svg" ]; then
                paires["$carte"]="front_back"
            fi
        
        # Pattern: *-recto.svg / *-verso.svg
        elif [[ "$nom_base" == *-recto ]]; then
            carte="${nom_base%-recto}"
            if [ -f "$REPERTOIRE/${carte}-verso.svg" ]; then
                paires["$carte"]="recto_verso"
            fi
        
        # Pattern: front-*.svg / back-*.svg
        elif [[ "$nom_base" == front-* ]]; then
            carte="${nom_base#front-}"
            if [ -f "$REPERTOIRE/back-${carte}.svg" ]; then
                paires["$carte"]="front_back_prefix"
            fi
        fi
    done
    
    # Afficher les paires trouvées
    for carte in "${!paires[@]}"; do
        echo "$carte:${paires[$carte]}"
    done
}

# Fonction de conversion SVG vers PNG
convertir_svg_png() {
    local fichier_svg="$1"
    local fichier_png="$2"
    
    if inkscape "$fichier_svg" \
        --export-type=png \
        --export-filename="$fichier_png" \
        --export-area-page \
        --export-dpi="$DPI" 2>/dev/null; then
        return 0
    else
        return 1
    fi
}

# Traitement des paires de cartes
echo "Recherche des paires de cartes..."

while IFS=':' read -r carte pattern; do
    [ -z "$carte" ] && continue
    
    echo "Traitement de la carte: $carte"
    
    # Déterminer les noms de fichiers selon le pattern
    case "$pattern" in
        "front_back")
            front_svg="$REPERTOIRE/${carte}-front.svg"
            back_svg="$REPERTOIRE/${carte}-back.svg"
            ;;
        "recto_verso")
            front_svg="$REPERTOIRE/${carte}-recto.svg"
            back_svg="$REPERTOIRE/${carte}-verso.svg"
            ;;
        "front_back_prefix")
            front_svg="$REPERTOIRE/front-${carte}.svg"
            back_svg="$REPERTOIRE/back-${carte}.svg"
            ;;
    esac
    
    # Conversion front
    front_png="$TEMP_DIR/fronts/${carte}_front.png"
    if convertir_svg_png "$front_svg" "$front_png"; then
        echo "  ✓ Front converti"
    else
        echo "  ✗ Erreur conversion front"
        ((compteur_erreurs++))
        continue
    fi
    
    # Conversion back
    back_png="$TEMP_DIR/backs/${carte}_back.png"
    if convertir_svg_png "$back_svg" "$back_png"; then
        echo "  ✓ Back converti"
    else
        echo "  ✗ Erreur conversion back"
        ((compteur_erreurs++))
        continue
    fi
    
    ((compteur_cartes++))
    
done < <(identifier_paires)

if [ $compteur_cartes -eq 0 ]; then
    echo "Aucune paire de cartes trouvée!"
    echo "Vérifiez que vos fichiers suivent une de ces conventions :"
    echo "  - nom-front.svg / nom-back.svg"
    echo "  - nom-recto.svg / nom-verso.svg"
    echo "  - front-nom.svg / back-nom.svg"
    exit 1
fi

echo "=============================================="
echo "Cartes traitées: $compteur_cartes"
echo "Erreurs: $compteur_erreurs"
echo "=============================================="

# Création des pages A4
echo "Assemblage des pages A4..."

# Lister et trier les fichiers
fronts=($(ls "$TEMP_DIR/fronts/"*.png 2>/dev/null | sort))
backs=($(ls "$TEMP_DIR/backs/"*.png 2>/dev/null | sort))

page_num=1
carte_idx=0

while [ $carte_idx -lt ${#fronts[@]} ]; do
    # Prendre jusqu'à 2 cartes par page A4
    cartes_page=()
    cartes_back_page=()
    
    for ((i=0; i<2 && (carte_idx + i)<${#fronts[@]}; i++)); do
        cartes_page+=("${fronts[$((carte_idx + i))]}")
        cartes_back_page+=("${backs[$((carte_idx + i))]}")
    done
    
    # Calculer les dimensions A4 paysage en pixels selon le DPI
    local a4_width_px=$((297 * DPI / 25))   # 297mm de largeur (A4 paysage)
    local a4_height_px=$((210 * DPI / 25))  # 210mm de hauteur (A4 paysage)
    
    # Créer la page des fronts
    if [ ${#cartes_page[@]} -eq 1 ]; then
        # Une seule carte - centrer sur la page A4 paysage
        montage "${cartes_page[0]}" -geometry +0+0 -background white -gravity center \
            -extent ${a4_width_px}x${a4_height_px} "$TEMP_DIR/pages/page_${page_num}_fronts.png"
    else
        # Deux cartes - côte à côte sur page A4 paysage
        montage "${cartes_page[@]}" -geometry +0+0 -tile 2x1 -background white \
            -extent ${a4_width_px}x${a4_height_px} "$TEMP_DIR/pages/page_${page_num}_fronts.png"
    fi
    
    # Créer la page des backs (ordre inversé pour impression recto-verso)
    if [ ${#cartes_back_page[@]} -eq 1 ]; then
        montage "${cartes_back_page[0]}" -geometry +0+0 -background white -gravity center \
            -extent ${a4_width_px}x${a4_height_px} "$TEMP_DIR/pages/page_${page_num}_backs.png"
    else
        # Inverser l'ordre pour l'impression recto-verso (droite-gauche devient gauche-droite)
        montage "${cartes_back_page[1]}" "${cartes_back_page[0]}" -geometry +0+0 -tile 2x1 -background white \
            -extent ${a4_width_px}x${a4_height_px} "$TEMP_DIR/pages/page_${page_num}_backs.png"
    fi
    
    echo "  Page $page_num créée (${#cartes_page[@]} carte(s))"
    
    ((page_num++))
    carte_idx=$((carte_idx + 2))
done

# Debug
ls -la "$TEMP_DIR/pages/"
identify "$TEMP_DIR/pages/"*.png
ls -la "$TEMP_DIR/front/"
identify "$TEMP_DIR/front/"*.png
ls -la "$TEMP_DIR/back/"
identify "$TEMP_DIR/back/"*.png

# Conversion en PDF avec format A4 paysage
echo "Génération des PDF..."

pdf_fronts="$REPERTOIRE/cartes_fronts.pdf"
pdf_backs="$REPERTOIRE/cartes_backs.pdf"
pdf_complet="$REPERTOIRE/cartes_impression.pdf"

# PDF des fronts - convertir directement les PNG en PDF
convert "$TEMP_DIR/pages/"*_fronts.png -density $DPI -units PixelsPerInch "$pdf_fronts"
echo "  ✓ PDF fronts: $(basename "$pdf_fronts")"

# PDF des backs
convert "$TEMP_DIR/pages/"*_backs.png -density $DPI -units PixelsPerInch "$pdf_backs"
echo "  ✓ PDF backs: $(basename "$pdf_backs")"

# PDF combiné (alternance front/back pour impression recto-verso)
pages_front=($(ls "$TEMP_DIR/pages/"*_fronts.png | sort))
pages_back=($(ls "$TEMP_DIR/pages/"*_backs.png | sort))

pages_alternees=()
for ((i=0; i<${#pages_front[@]}; i++)); do
    pages_alternees+=("${pages_front[$i]}")
    pages_alternees+=("${pages_back[$i]}")
done

convert "${pages_alternees[@]}" -density $DPI -units PixelsPerInch "$pdf_complet"
echo "  ✓ PDF complet: $(basename "$pdf_complet")"

echo "=============================================="
echo "Génération terminée avec succès!"
echo ""
echo "Fichiers générés dans $REPERTOIRE :"
echo "  - cartes_fronts.pdf (fronts uniquement)"
echo "  - cartes_backs.pdf (backs uniquement)"  
echo "  - cartes_impression.pdf (alternance front/back)"
echo ""
echo "Pour l'impression recto-verso:"
echo "  1. Imprimez les pages impaires de cartes_impression.pdf"
echo "  2. Retournez le papier"
echo "  3. Imprimez les pages paires"
echo ""
echo "Ou utilisez cartes_fronts.pdf et cartes_backs.pdf séparément."