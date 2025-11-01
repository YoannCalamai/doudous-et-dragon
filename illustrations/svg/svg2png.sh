#!/bin/bash

# Script de conversion SVG vers PNG avec Inkscape
# Usage: ./svg_to_png.sh <répertoire> [largeur] [hauteur]

# Vérification des paramètres
if [ $# -eq 0 ]; then
    echo "Usage: $0 <répertoire> [largeur] [hauteur]"
    echo "Exemple: $0 /chemin/vers/svg 1024 768"
    echo "Si largeur/hauteur non spécifiées, les dimensions originales seront conservées"
    exit 1
fi

# Variables
REPERTOIRE="$1"
LARGEUR="$2"
HAUTEUR="$3"

# Vérification que le répertoire existe
if [ ! -d "$REPERTOIRE" ]; then
    echo "Erreur: Le répertoire '$REPERTOIRE' n'existe pas."
    exit 1
fi

# Vérification qu'Inkscape est installé
if ! command -v inkscape &> /dev/null; then
    echo "Erreur: Inkscape n'est pas installé ou n'est pas dans le PATH."
    exit 1
fi

# Compteurs pour le suivi
compteur_total=0
compteur_reussi=0
compteur_echec=0

echo "Conversion des fichiers SVG en PNG dans le répertoire: $REPERTOIRE"
if [ -n "$LARGEUR" ] && [ -n "$HAUTEUR" ]; then
    echo "Dimensions spécifiées: ${LARGEUR}x${HAUTEUR}"
fi
echo "----------------------------------------"

# Parcourir tous les fichiers SVG du répertoire
for fichier_svg in "$REPERTOIRE"/*.svg; do
    # Vérifier si des fichiers SVG existent
    if [ ! -e "$fichier_svg" ]; then
        echo "Aucun fichier SVG trouvé dans le répertoire."
        exit 0
    fi
    
    # Extraire le nom de base sans extension
    nom_base=$(basename "$fichier_svg" .svg)
    fichier_png="$REPERTOIRE/${nom_base}.png"
    
    echo "Conversion: $(basename "$fichier_svg") -> ${nom_base}.png"
    
    # Commande Inkscape selon les paramètres
    if [ -n "$LARGEUR" ] && [ -n "$HAUTEUR" ]; then
        # Avec dimensions spécifiées
        if inkscape "$fichier_svg" --export-type=png --export-filename="$fichier_png" --export-width="$LARGEUR" --export-height="$HAUTEUR" 2>/dev/null; then
            echo "  ✓ Conversion réussie (${LARGEUR}x${HAUTEUR})"
            ((compteur_reussi++))
        else
            echo "  ✗ Erreur lors de la conversion"
            ((compteur_echec++))
        fi
    else
        # Sans dimensions spécifiées (taille originale)
        if inkscape "$fichier_svg" --export-type=png  --export-area-page --export-filename="$fichier_png" 2>/dev/null; then
            echo "  ✓ Conversion réussie (taille originale)"
            ((compteur_reussi++))
        else
            echo "  ✗ Erreur lors de la conversion"
            ((compteur_echec++))
        fi
    fi
    
    ((compteur_total++))
done

echo "----------------------------------------"
echo "Résumé de la conversion:"
echo "  Total de fichiers traités: $compteur_total"
echo "  Conversions réussies: $compteur_reussi"
echo "  Conversions échouées: $compteur_echec"

if [ $compteur_echec -eq 0 ]; then
    echo "Toutes les conversions ont été effectuées avec succès!"
    exit 0
else
    echo "Certaines conversions ont échoué."
    exit 1
fi