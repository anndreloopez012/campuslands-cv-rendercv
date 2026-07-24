# Campuslands CV RenderCV

Repositorio educativo para que los estudiantes de Campuslands creen un CV profesional, versionado con Git y compilado a PDF con RenderCV.

La idea es simple: el estudiante edita un archivo YAML con su informacion real, ejecuta un comando y obtiene un CV limpio, ordenado y listo para enviar a empresas.

## Para que sirve

Este repositorio ayuda a que cada estudiante:

- cree su propio repositorio de CV
- entienda que informacion debe colocar
- escriba logros de forma profesional
- evite inflar conocimientos que no domina
- genere un PDF desde datos estructurados
- practique Git con un proyecto real de marca personal

## Herramienta usada

Usamos RenderCV como motor de compilacion. RenderCV permite escribir el CV en YAML y generar PDF, HTML, Markdown, Typst y PNG con formato profesional.

Documentacion oficial: https://docs.rendercv.com  
Repositorio oficial: https://github.com/rendercv/rendercv

Este repositorio no copia el codigo interno de RenderCV. Lo usa como dependencia y agrega una guia educativa adaptada a Campuslands.

## Estructura

```text
campuslands-cv-rendercv/
├── README.md
├── CONTRIBUTING.md
├── CREDITOS.md
├── LICENSE
├── Dockerfile
├── docker-compose.yml
├── requirements.txt
├── datos/
│   └── estudiante.ejemplo.yaml
├── plantillas/
│   ├── cv-primer-empleo.yaml
│   ├── cv-backend.yaml
│   └── cv-fullstack.yaml
├── docs/
│   ├── paso-a-paso.md
│   ├── como-llenar-tu-cv.md
│   ├── arquitectura-recomendada.md
│   └── revision-final.md
├── prompts/
│   ├── prompt-arquitectura-cv.md
│   └── prompt-redaccion-cv.md
└── scripts/
    ├── compilar-cv.sh
    └── validar-repo.sh
```

## Inicio rapido con Docker

Requisito: tener Docker instalado.

1. Clona este repositorio.

```bash
git clone https://github.com/anndreloopez012/campuslands-cv-rendercv.git
cd campuslands-cv-rendercv
```

2. Copia el archivo de ejemplo.

```bash
cp datos/estudiante.ejemplo.yaml datos/mi-cv.yaml
```

3. Edita `datos/mi-cv.yaml` con tu informacion real.

4. Compila tu CV.

```bash
docker compose run --rm rendercv bash scripts/compilar-cv.sh datos/mi-cv.yaml
```

5. Revisa el PDF en `datos/rendercv_output/`.

## Inicio rapido sin Docker

Requisito: Python 3.12 o superior.

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
cp datos/estudiante.ejemplo.yaml datos/mi-cv.yaml
bash scripts/compilar-cv.sh datos/mi-cv.yaml
```

En Windows PowerShell, usa Git Bash o una terminal compatible con Bash para ejecutar los scripts:

```powershell
py -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
copy datos\estudiante.ejemplo.yaml datos\mi-cv.yaml
bash scripts/compilar-cv.sh datos/mi-cv.yaml
```

## Flujo recomendado para estudiantes

1. Crear un repositorio propio con el nombre que quieran usar para su CV.
2. Copiar esta estructura.
3. Trabajar sobre una rama personal.
4. Editar solo el archivo `datos/mi-cv.yaml`.
5. Compilar el PDF.
6. Revisar ortografia, orden, fechas y enlaces.
7. Subir cambios con commits profesionales.

## Convencion de ramas

- `main`: version final del CV.
- `dev`: version en preparacion.
- `feature/actualiza-experiencia`: cambios puntuales.
- `docs/mejora-redaccion`: mejoras de redaccion o documentacion.

## Stack Campuslands que puedes mostrar

Incluye solo lo que realmente has practicado:

- Python
- GitHub
- HTML / CSS
- JavaScript
- MySQL I
- MySQL II
- MongoDB I
- MongoDB II
- Java
- Node.js
- PHP
- C#
- Spring Boot
- Express
- Laravel
- .NET

## Comandos importantes

Validar estructura:

```bash
bash scripts/validar-repo.sh
```

Compilar ejemplo:

```bash
bash scripts/compilar-cv.sh datos/estudiante.ejemplo.yaml
```

Compilar tu CV:

```bash
bash scripts/compilar-cv.sh datos/mi-cv.yaml
```

## Documentacion principal

- [Paso a paso](docs/paso-a-paso.md)
- [Como llenar tu CV](docs/como-llenar-tu-cv.md)
- [Arquitectura recomendada](docs/arquitectura-recomendada.md)
- [Revision final](docs/revision-final.md)
- [Prompt para arquitectura del CV](prompts/prompt-arquitectura-cv.md)
- [Prompt para redaccion profesional](prompts/prompt-redaccion-cv.md)
