#!/usr/bin/env bash
# Genera el paquete ZIP de publicación con las versiones Windows y Linux.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

VERSION="1.0.0"
NAME="alcobendas-contactos-v${VERSION}"
STAGE="dist/release/${NAME}"

echo "==> Compilando artefactos"
./scripts/build.sh

echo "==> Montando paquete ${NAME}"
rm -rf dist/release
mkdir -p "$STAGE/windows" "$STAGE/linux" "$STAGE/data" "$STAGE/docs"

cp README.md CHANGELOG.md LICENSE "$STAGE/"
cp docs/*.md "$STAGE/docs/"
cp data/contacts.csv data/people.csv data/sources.csv "$STAGE/data/"

cp dist/windows/AlcobendasContactos.exe "$STAGE/windows/"
cp windows/alcobendas.bat windows/LEEME.txt "$STAGE/windows/"

cp dist/linux/AlcobendasContactos.jar dist/linux/alcobendas linux/LEEME.txt "$STAGE/linux/"
chmod +x "$STAGE/linux/alcobendas"

echo "==> Creando ZIP"
( cd dist/release && zip -r -q "${NAME}.zip" "${NAME}" )
sha256sum "dist/release/${NAME}.zip" | tee "dist/release/${NAME}.zip.sha256"

echo ""
echo "Paquete listo: dist/release/${NAME}.zip"
