# Arquitectura recomendada para tu repositorio de CV

Cada estudiante puede usar este repo como base y llevarlo a su propio GitHub.

## Estructura minima

```text
mi-cv/
├── README.md
├── datos/
│   └── mi-cv.yaml
├── docs/
│   └── notas-de-revision.md
├── scripts/
│   └── compilar-cv.sh
├── requirements.txt
└── .gitignore
```

## Que debe ir en cada parte

`README.md`:

- como compilar el CV
- que herramienta usa
- ultima version estable
- enlace al PDF si decides publicarlo

`datos/mi-cv.yaml`:

- contenido real del CV
- proyectos
- formacion
- stack tecnico

`docs/notas-de-revision.md`:

- pendientes de mejora
- feedback recibido
- tecnologias que faltan practicar antes de ponerlas en el CV

`scripts/compilar-cv.sh`:

- comando unico para generar el PDF

`.gitignore`:

- carpetas generadas
- archivos temporales
- datos privados

## Ramas recomendadas

```text
main
dev
feature/actualiza-proyectos
docs/mejora-redaccion
fix/corrige-enlaces
```

## Flujo profesional

```bash
git checkout dev
git pull origin dev
git checkout -b docs/mejora-redaccion
bash scripts/compilar-cv.sh datos/mi-cv.yaml
git add datos/mi-cv.yaml
git commit -m "docs(cv): mejora redaccion de proyectos"
git push -u origin docs/mejora-redaccion
```

Luego se abre Pull Request hacia `dev`.

Cuando el CV ya esta revisado, `dev` se puede pasar a `main`.
