#!/usr/bin/env bash
# Compila y empaqueta la versión Java en un único JAR con los datos incrustados.
set -euo pipefail
cd "$(dirname "$0")"

if ! command -v javac >/dev/null 2>&1; then
  echo "ERROR: se necesita javac (JDK 17 o superior)." >&2
  exit 1
fi

rm -rf build
mkdir -p build/classes/data

javac -encoding UTF-8 -d build/classes src/AlcobendasContactos.java
cp ../data/contacts.csv ../data/people.csv ../data/sources.csv build/classes/data/

jar --create --file build/AlcobendasContactos.jar \
    --main-class AlcobendasContactos -C build/classes .

echo "OK: java/build/AlcobendasContactos.jar"
