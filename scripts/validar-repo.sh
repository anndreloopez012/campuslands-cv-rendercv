#!/usr/bin/env bash
set -euo pipefail

requeridos=(
  "README.md"
  "CONTRIBUTING.md"
  "LICENSE"
  "CREDITOS.md"
  "requirements.txt"
  "Dockerfile"
  "docker-compose.yml"
  "datos/estudiante.ejemplo.yaml"
  "plantillas/cv-backend.yaml"
  "plantillas/cv-fullstack.yaml"
  "plantillas/cv-primer-empleo.yaml"
  "docs/paso-a-paso.md"
  "docs/como-llenar-tu-cv.md"
  "docs/arquitectura-recomendada.md"
  "docs/revision-final.md"
  "prompts/prompt-arquitectura-cv.md"
  "prompts/prompt-redaccion-cv.md"
)

for archivo in "${requeridos[@]}"; do
  if [ ! -e "$archivo" ]; then
    echo "Falta archivo requerido: $archivo"
    exit 1
  fi
done

if find . -path "./.git" -prune -o -path "./.venv" -prune -o -path "./rendercv_output" -prune -o -name "*.docx" -print | grep -q .; then
  echo "No subas archivos Word. Este repo trabaja CV como YAML y genera PDF."
  exit 1
fi

if grep -R -E "NOMBRE_COMPLETO|correo@ejemplo.com|USUARIO_GITHUB" datos/estudiante.ejemplo.yaml plantillas docs README.md >/dev/null; then
  echo "Validacion de placeholders correcta: hay ejemplos editables para estudiantes."
fi

echo "Repositorio validado correctamente."
