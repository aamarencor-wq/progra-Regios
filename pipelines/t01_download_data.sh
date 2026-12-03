#!/usr/bin/env bash
set -e

mkdir -p data/raw

# Fuente: Electric Vehicle Population Data, Washington State Department of Licensing (data.wa.gov)
curl -fL --retry 3 \
     "https://data.wa.gov/api/v3/views/f6w7-q2d2/export.csv" \
    -o data/raw/vehiculos_electricos.csv

echo "Datos descargados en data/raw/vehiculos_electricos.csv"