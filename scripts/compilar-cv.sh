#!/usr/bin/env bash
set -euo pipefail

ARCHIVO="${1:-datos/estudiante.ejemplo.yaml}"

if [ ! -f "$ARCHIVO" ]; then
  echo "No existe el archivo: $ARCHIVO"
  echo "Ejemplo: bash scripts/compilar-cv.sh datos/mi-cv.yaml"
  exit 1
fi

rendercv render "$ARCHIVO"

echo ""
echo "CV generado correctamente."
echo "Busca el PDF en la carpeta rendercv_output/ que se crea junto al archivo YAML compilado."
