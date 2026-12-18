#!/usr/bin/env bash
# Crea el repositorio Git con ramas, commits y la etiqueta v1.0.0.
# Uso: en la raíz del proyecto (donde está README.md), con Git instalado y configurado:
#   git config --global user.name "Tu Nombre"
#   git config --global user.email "tu_correo@ejemplo.com"
#   bash 02_Gestion_CI_CD/Registro_de_Cambios/crear_historial.sh
# Los commits llevan la fecha en que lo ejecutes.
set -euo pipefail
[ -d .git ] && { echo "Ya existe .git; no se hace nada."; exit 1; }
git init -q -b main
git add README.md .gitignore
git commit -q -m "chore: estructura inicial del repositorio con README y .gitignore"
git checkout -q -b develop

rama() { # rama mensaje_commit mensaje_merge rutas...
  local r=$1 c=$2 m=$3; shift 3
  git checkout -q -b "$r" develop
  git add -- "$@"
  git commit -q -m "$c"
  git checkout -q develop
  git merge -q --no-ff "$r" -m "$m"
}
rama docs/requisitos "docs: documento integrador, visión, planeación y requisitos" "Merge docs/requisitos en develop" \
  01_Documentacion_Tecnica/01_Documento_Integrador.pdf 01_Documentacion_Tecnica/02_Vision_y_Planeacion 01_Documentacion_Tecnica/03_Ingenieria_de_Requisitos
rama docs/diseno "docs: SDD, arquitectura, diagramas UML, modelo de datos, prototipos y patrones" "Merge docs/diseno en develop" \
  01_Documentacion_Tecnica/04_Diseno_de_Software 01_Documentacion_Tecnica/05_Patrones_y_Calidad_Interna
rama feat/software "feat: implementación de la plataforma CUH con refactorización y release 1.0.0" "Merge feat/software en develop" \
  03_Software
rama test/calidad "test: pruebas, evidencias, trazabilidad y registro de calidad" "Merge test/calidad en develop" \
  05_Pruebas_y_Calidad
rama ci/pipeline "ci: flujo de integración y entrega continua, planes de despliegue y rollback" "Merge ci/pipeline en develop" \
  .github 02_Gestion_CI_CD/Diagrama_CI_CD.pdf 02_Gestion_CI_CD/Plan_de_Despliegue.pdf 02_Gestion_CI_CD/Plan_de_Rollback.pdf 02_Gestion_CI_CD/Registro_de_Liberacion.pdf 02_Gestion_CI_CD/Evidencias_de_Ejecucion
rama docs/manual-mantenimiento "docs: manual de usuario, mantenimiento, video y colaboración técnica (pendientes)" "Merge docs/manual-mantenimiento en develop" \
  04_Manual_de_Usuario 01_Documentacion_Tecnica/06_Mantenimiento 06_Video_Demostrativo 07_Colaboracion_Tecnica
rama docs/control-versiones "docs: guía y script de control de versiones" "Merge docs/control-versiones en develop" \
  02_Gestion_CI_CD/Registro_de_Cambios

if [ -n "$(git status --porcelain)" ]; then echo "Aviso: quedaron archivos sin commitear:"; git status --short; fi
git checkout -q main
git merge -q --no-ff develop -m "release: versión 1.0.0"
git tag -a v1.0.0 -m "Versión 1.0.0 de la plataforma CUH"
git checkout -q develop
git log --graph --oneline --all > 02_Gestion_CI_CD/Registro_de_Cambios/historial_git.txt
git add 02_Gestion_CI_CD/Registro_de_Cambios/historial_git.txt
git commit -q -m "docs: registro del historial de ramas y commits"
echo "Listo. Ramas: main y develop. Etiqueta: v1.0.0"
