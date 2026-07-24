# Guia de contribucion

Este repositorio esta pensado para estudiantes de Campuslands que quieren aprender a crear y mantener su CV como un proyecto profesional.

## Reglas de ramas

- `main`: CV estable y listo para compartir.
- `dev`: cambios en preparacion.
- ramas personales: `feature/nombre-cambio`, `docs/nombre-cambio`, `fix/nombre-cambio`.

No trabajes directo sobre `main`.

## Flujo recomendado

```bash
git checkout dev
git pull origin dev
git checkout -b feature/actualiza-cv
```

Realiza tus cambios, valida y compila:

```bash
bash scripts/validar-repo.sh
bash scripts/compilar-cv.sh datos/mi-cv.yaml
```

Sube tu rama:

```bash
git add datos/mi-cv.yaml README.md
git commit -m "docs(cv): actualiza perfil profesional"
git push -u origin feature/actualiza-cv
```

Luego abre un Pull Request hacia `dev`.

## Commits profesionales

Formato:

```text
tipo(scope): descripcion corta
```

Ejemplos:

```text
docs(cv): agrega proyectos de backend
fix(cv): corrige enlace de github
feat(template): agrega plantilla fullstack
chore(repo): actualiza validacion
```

Tipos permitidos:

| Tipo | Uso |
|---|---|
| `docs` | Cambios de contenido, guias o CV |
| `feat` | Nueva plantilla, seccion o recurso |
| `fix` | Correccion de datos, enlaces o errores |
| `style` | Ajustes de formato |
| `chore` | Configuracion interna |
| `refactor` | Reorganizacion sin cambiar contenido |

## Que no se debe subir

- CVs con datos falsos.
- Archivos Word.
- Archivos PDF generados si el instructor no lo pide.
- Datos privados innecesarios.
- Informacion de otros estudiantes.
- Cambios directos a `main`.

## Criterios de aceptacion

Un PR se acepta si:

- compila sin errores
- tiene informacion real
- los enlaces funcionan
- el CV es claro y profesional
- no exagera tecnologias
- mantiene buena ortografia
- respeta la estructura del repo
