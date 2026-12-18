# Guía de control de versiones

## Ramas
- `main`: solo versiones liberadas; cada una lleva etiqueta (`v1.0.0`).
- `develop`: integración del trabajo en curso.
- Ramas de trabajo desde `develop`, con prefijo: `feat/`, `fix/`, `docs/`, `test/`, `ci/`.

## Flujo
1. Crear un issue en GitHub.
2. Crear la rama desde `develop` y hacer commits pequeños.
3. Abrir un pull request hacia `develop` (usa la plantilla de `.github`) y esperar a que pase el CI.
4. Combinar. Para liberar, pull request de `develop` a `main` y crear la etiqueta.

## Mensajes de commit
`tipo: descripción corta` con tipos `feat`, `fix`, `docs`, `test`, `ci`, `refactor`, `chore`.

## Crear el repositorio
1. Instala Git y configura tu nombre y correo (ver el encabezado de `crear_historial.sh`).
2. Desde la raíz del proyecto: `bash 02_Gestion_CI_CD/Registro_de_Cambios/crear_historial.sh`
3. En GitHub crea un repositorio vacío y, sin README, ejecuta:
   ```
   git remote add origin https://github.com/TU_USUARIO/TU_REPO.git
   git push -u origin main develop --tags
   ```
4. Revisa la pestaña Actions: el CI debe correr y, por la etiqueta `v1.0.0`, publicar la release.

## Lo que debes hacer tú en GitHub
Los issues y pull requests no se pueden crear desde el script. Crea los issues de `issues_sugeridos.md`, y en adelante trabaja los cambios con rama y pull request. Cuando el CI haya corrido, guarda capturas en `Evidencias_de_Ejecucion/` y enlaza los issues y pull requests en este archivo.
