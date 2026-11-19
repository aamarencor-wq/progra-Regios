# progra-Regios

Nombre del equipo; Regios

Nombres de los integrantes;
Integrante A: Armando Antonio Marenco Rodezno
Integrante B: Josué De Jesús Escobosa Burgara

Descripción breve de la base de datos;
Por lo que se puede observar y hacer desde la terminal, esta es una base del total de vehículos eléctricos en el estado de Washington en Estados Unidos a través de varios años. En total, la base cuenta con 300,142 vehículos registrados. Las columnas de la base incluyen: el condado, ciudad, C.P., año, quién lo fabrica, si es un vehículo híbrido o eléctrico, su autonomía eléctrica, etc. 

Fuente de los datos;
https://data.wa.gov/api/views/f6w7-q2d2/rows.csv

Instrucciones para descargar los datos, si no están versionados;
curl -L "https://data.wa.gov/api/views/f6w7-q2d2/rows.csv" -o data/datos.csv

Descripción breve del objetivo del análisis;
Hacer una exploración inicial y desarrollar hallazgos utilizando comandos de CLI. A la vez, se hizo un reporte entre pares en un solo repositorio para practicar ejercicios de git como merges, pull requests, resolución de conflictos, etc.

Ubicación del reporte final.
El reporte final esta en el branch de Main en docs/reporte.md

---

# Tarea 4: De datos crudos a un reporte reproducible

## Equipo
- Armando Antonio Marenco Rodezno
- Josué De Jesús Escobosa Burgara

## Fuente de datos
- **Nombre:**
- **Institución / fuente:**
- **Enlace:**
- **Condiciones de uso:**
- **Cobertura (temporal / geográfica):**

## Pregunta central

## Unidad de observación

## Variables principales
| Columna | Descripción | Tipo |
|---|---|---|

## Capas en DuckDB
- `raw`:
- `clean`:
- `model`:

## Decisiones de limpieza

## Cómo reproducir el proyecto

1. Instalar dependencias: `uv sync`
2. Descargar los datos:
   `mkdir -p data/raw data/db`
   `curl -L "<URL>" -o data/raw/<nombre>.csv`
3. Construir la base:
   `duckdb data/db/<nombre>.duckdb -f sql/01_raw.sql`
   `duckdb data/db/<nombre>.duckdb -f sql/02_clean.sql`
   `duckdb data/db/<nombre>.duckdb -f sql/03_model.sql`
4. Ejecutar los notebooks en orden: `nb01_estructura_perfilado.ipynb` y `nb02_preguntas_visualizaciones.ipynb`
5. Renderizar el reporte: `quarto preview --port 13002`

## Reporte
- Audiencia:
- Hallazgos principales:
- Figuras publicadas: `docs/imgs/`

## Reflexión
- ¿Qué fue lo más difícil?
- ¿Qué hallazgo es más sólido y cuál más frágil?
- ¿Qué cambiaríamos con más tiempo?