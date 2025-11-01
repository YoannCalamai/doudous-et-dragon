#!/bin/bash

# install dépendances --> sudo apt-get install typr imagemagick inkscape poppler-utils

# before running this script, please generate the typr pdf

OUTPUT_DIR="generated_files"
EXPORT_DIR="dist"

mkdir -p "$EXPORT_DIR"

EXPORT_DIR="dist"

mkdir -p "$EXPORT_DIR"

pdfunite livret/doudousdragon-livretdoudou.pdf livret/doudousdragon-4ecouv.pdf "$EXPORT_DIR/DoudousEtDragon-LivretDesDoudous.pdf"
pdfunite livret/doudousdragon-livretgardienne.pdf livret/doudousdragon-4ecouv.pdf "$EXPORT_DIR/DoudousEtDragon-LivretDeLaGardienne.pdf"
bash gardienne/cardpdfgenerator.sh gardienne/output
pdfunite livret/doudousdragon-listedesgardiennes.pdf gardienne/output/cartes_impression.pdf livret/doudousdragon-4ecouv.pdf "$EXPORT_DIR/DoudousEtDragon-ListeDesGardiennes.pdf"

cd ..