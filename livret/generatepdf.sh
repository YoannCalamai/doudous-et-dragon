#!/bin/bash

# Script de génération de livrets du jeu
# Usage: ./generatepdf.sh

EXPORT_DIR="dist"

mkdir -p "$EXPORT_DIR"

pdfunite livret/doudousdragon-livretdoudou.pdf livret/doudousdragon-4ecouv.pdf "$EXPORT_DIR/DoudousEtDragon-LivretDesDoudous.pdf"

pdfunite livret/doudousdragon-livretgardienne.pdf livret/doudousdragon-4ecouv.pdf "$EXPORT_DIR/DoudousEtDragon-LivretDeLaGardienne.pdf"

pdfunite livret/doudousdragon-listedesgardiennes.pdf livret/doudousdragon-4ecouv.pdf "$EXPORT_DIR/DoudousEtDragon-ListeDesGardiennes.pdf"


