# Paso a paso para crear tu CV

Esta guia esta pensada para que puedas crear tu CV aunque nunca hayas usado RenderCV.

## 1. Crea tu propio repositorio

En GitHub crea un repositorio con un nombre claro.

Ejemplos recomendados:

- `cv-nombre-apellido`
- `nombre-apellido-cv`
- `curriculum-nombre-apellido`

Evita nombres como:

- `prueba`
- `cv-final-final`
- `documentos`

## 2. Clona este repositorio base

```bash
git clone https://github.com/anndreloopez012/campuslands-cv-rendercv.git
cd campuslands-cv-rendercv
```

## 3. Copia una plantilla

Si estas buscando tu primera oportunidad:

```bash
cp plantillas/cv-primer-empleo.yaml datos/mi-cv.yaml
```

Si te enfocas en backend:

```bash
cp plantillas/cv-backend.yaml datos/mi-cv.yaml
```

Si quieres mostrar perfil fullstack:

```bash
cp plantillas/cv-fullstack.yaml datos/mi-cv.yaml
```

## 4. Edita tus datos

Abre `datos/mi-cv.yaml` y cambia:

- `NOMBRE_COMPLETO`
- `correo@ejemplo.com`
- `USUARIO_GITHUB`
- `USUARIO_LINKEDIN`
- ciudad
- proyectos
- stack que realmente dominas
- formacion
- fortalezas

No cambies la estructura si todavia no entiendes YAML.

## 5. Compila tu CV

Con Docker:

```bash
docker compose run --rm rendercv bash scripts/compilar-cv.sh datos/mi-cv.yaml
```

Sin Docker:

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
bash scripts/compilar-cv.sh datos/mi-cv.yaml
```

## 6. Revisa el resultado

El PDF queda junto al archivo YAML que compilaste. Si usaste `datos/mi-cv.yaml`, queda en:

```text
datos/rendercv_output/
```

Revisa:

- que tu nombre este correcto
- que el correo funcione
- que GitHub y LinkedIn abran bien
- que no haya tecnologias falsas
- que los proyectos expliquen que hiciste
- que el PDF no pase de 1 pagina si estas empezando

## 7. Sube tus cambios

```bash
git checkout -b feature/mi-cv
git add datos/mi-cv.yaml
git commit -m "docs(cv): crea primera version del curriculum"
git push -u origin feature/mi-cv
```

Luego abre un Pull Request hacia `dev`.

## 8. Publica tu version final

Cuando el CV este revisado, puedes pasar el cambio a `main`.

`main` debe representar el CV que si compartirias con una empresa.
