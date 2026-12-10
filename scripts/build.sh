#!/usr/bin/env bash
# Compila las dos implementaciones y deja los artefactos en dist/.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

echo "==> 1/3 Compilando versión Java (Linux)"
./java/build.sh
mkdir -p dist/linux
cp java/build/AlcobendasContactos.jar dist/linux/AlcobendasContactos.jar
cp linux/alcobendas dist/linux/alcobendas
chmod +x dist/linux/alcobendas

echo "==> 2/3 Publicando versión .NET (Windows win-x64, autocontenida)"
mkdir -p dist/windows
dotnet publish dotnet/AlcobendasContactos.csproj -c Release -r win-x64 \
  --self-contained true -p:PublishSingleFile=true -p:EnableCompressionInSingleFile=true \
  -o dist/windows
rm -f dist/windows/AlcobendasContactos.pdb

echo "==> 3/3 Compilando .NET para pruebas locales (Linux)"
dotnet build dotnet/AlcobendasContactos.csproj -c Release -o dist/dotnet-local >/dev/null

echo ""
echo "Artefactos generados:"
ls -lh dist/windows/AlcobendasContactos.exe dist/linux/AlcobendasContactos.jar
