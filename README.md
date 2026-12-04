# progra-Regios

Nombre del equipo: Regios

## Equipo
- Armando Antonio Marenco Rodezno
- Josué De Jesús Escobosa Burgara

Descripción breve de la base de datos;
Por lo que se puede observar y hacer desde la terminal, esta es una base del total de vehículos eléctricos en el estado de Washington en Estados Unidos a través de varios años. En total, la base cuenta con 304,258 vehículos registrados. Las columnas de la base incluyen: el condado, ciudad, C.P., año, quién lo fabrica, si es un vehículo híbrido o eléctrico, su autonomía eléctrica, etc. 

Fuente de los datos;
https://data.wa.gov/api/views/f6w7-q2d2/rows.csv

Descripción del Producto:
Análisis de los vehículos eléctricos registrados en el estado de Washington, organizado en repositorio cuyo pipeline es reproducible: descarga de datos con Bash, construcción de una base DuckDB en tres capas (raw, clean, model), notebooks de perfilado y visualización, y un reporte Quarto publicado automáticamente con GitHub Actions. El análisis puede reproducirse con o sin la aplicación de Docker


# Projecto Final: Desarrollo y entrega de un producto de datos reproducible

## Fuente de Datos

- **Nombre:** Electric Vehicle Population Data
- **Fuente:** Departamento de Licencias del estado de Washington (Washington State Department of Licensing), publicada en el portal de datos abiertos data.wa.gov.
- **Enlace de descarga:** https://data.wa.gov/api/views/f6w7-q2d2/rows.csv
- **Condiciones de uso:** datos de acceso público publicados en data.wa.gov. 
- **Fecha de descarga:** 19 de noviembre de 2026 (304,258 vehículos). La base se actualiza constantemente, por lo que una descarga posterior puede tener un número distinto de filas.


## Pregunta Central y de Análisis

¿Cómo se distribuyen geográficamente los vehículos eléctricos y cómo se comparan sus características?

Preguntas específicas:

1. ¿Qué condados tienen más vehículos?
2. ¿Cuántos vehículos eléctricos e híbridos hay en cada condado?
3. ¿Cuál modelo de carro tiene más rango eléctrico en promedio?
4. ¿Cuál fabricante produce la mayor cantidad de vehículos en cada condado? (top 3 por condado)
5. ¿Cuántos vehículos son elegibles como CAFV, en porcentaje, en cada condado?


## Estructura del Repositorio y Capas de DuckDB

### Repositorio: 
```
.
├── .github/workflows/pages.yml   
├── data/
│   ├── raw/datos.csv         # CSV Descargado
│   └── db/datos.ducksb       # Base DuckDB
├── pipelines/
│   ├── t01_download_data.sh  # Descarga el CSV
│   └── t02_build_db.sh       # Construye DuckDB desde cero
├── sql/
│   ├── 01_raw.sql
│   ├── 02_clean.sql
│   └── 03_model.sql
├── src/
│   └── progra_regios/db/modulo.py          # Modulo para conectar a DuckDB a través de "from progra_regios.db.modulo import myquery"
├── notebooks/
│   ├── nb01_estructura_perfilado.ipynb
│   └── nb02_preguntas_visualizaciones.ipynb
├── docs/
│   ├── reporte.qmd           # Reporte Quarto
│   └── imgs/                 # Figuras finales
├── Dockerfile
├── docker-compose.yml
├── .dockerignore
├── .envrc                    # Variables del proyecto
├── _quarto.yml               # Configuración del sitio
├── index.qmd                 # Página de inicio del sitio
├── pyproject.toml
├── uv.lock
├── CHANGELOG.md              # Cambios de la Tarea 4
└── README.md
```

### Capas DuckDB

- Raw: Establece la base de datos y genera cada variable según el tipo de variable en la que esta clasificada en la base de datos
- Clean: Renombre y selección de columnas, clasificación de variables, concentración en el estado de Washington
- Model: Elaboración de bases de datos por pregunta de análisis


## Instrucciones para reproducir el análisis con Docker y sin Docker

Todos los comandos se ejecutan desde la raíz del repositorio

### Sin Docker

```bash
# Clonar el repositorio
git clone git@github.com:aamarencor-wq/progra-Regios.git
cd progra-Regios

# Instalar dependencias
uv sync --locked

# Autorizar .envrc (define DB y activa .venv)
direnv allow   # Tener configurado: eval "$(direnv hook bash)" en ~/.bashrc, o eval "$(direnv hook zsh)" en ~/.zshrc
echo $DB    # Debe mostrar .../progra-Regios/data/db/vehiculos_electricos.duckdb

# Descargar base de datos y construir DuckDB
bash pipelines/t01_download_data.sh
bash pipelines/t02_build_db.sh

# Consultar la base
duckdb "$DB" -c "SHOW ALL TABLES;"  # Usar .quit para salir de DuckDB

# Generar las gráficas
uv run jupyter lab   # Después abrir el enlace localhost que aparece en Terminal. Ir a la carpeta de notebooks y correr todas las celdas del primer notebook seguido por el segundo. Las gráficas estan guardadas docs/imgs. Para regenerar las gráficas con nueva información se debe correr otra vez desde la execución del pipeline
```

### Con Docker

```bash
# Clonar el repositorio
git clone git@github.com:aamarencor-wq/progra-Regios.git
cd progra-Regios

# Construir la imagen e iniciar el servicio
docker compose build
docker compose up -d

# Descargar datos y construir DuckDB dentro del contenedor
docker compose exec analysis bash pipelines/t01_download_data.sh
docker compose exec analysis bash pipelines/t02_build_db.sh

# Consultar la base dentro del contenedor
docker compose exec analysis bash
duckdb "$DB"   # salir con .quit y luego exit

# Acceder a Jupyter Lab
docker compose logs analysis   # Después abrir el enlace localhost que aparece en Terminal. Ir a la carpeta de notebooks y correr todas las celdas del primer notebook seguido por el segundo. Las gráficas estan guardadas docs/imgs. Para regenerar las gráficas con nueva información se debe correr otra vez desde la execución del pipeline

# Detener el localhost
docker compose down
```


## Requisitos y Versiones Actualizadas

| Herramienta | Versión usada |
|---|---|
| Python | 3.12.14 |
| uv | 0.13.1 |
| DuckDB | 2.0.0 |
| matplotlib | 3.11.2 |
| pandas | 3.1.1 |
| seaborn | 0.13.12 |
| direnv | 2.38.2 |
| JupyterLab | 4.6.7 |
| Docker | 29.9.3 |
| Quarto | 1.11.9 |


## Visualización del Reporte

Enlace al sitio: https://aamarencor-wq.github.io/progra-Regios/

En computadora localhost: 

```bash
quarto preview . --port 13002
```

### Publicación automática con Github

El directorio ".github/workflows/pages.yml" ejecuta el sitio con cada "git push" a la rama Main, o através de la pestaña "Actions". El workflow no ejecuta nada y solamente muestra gráficas ya generadas en "docs/imgs". Para actualizar las gráficas de debe hacer el proceso mencionado anteriormente.


## Verificación de ambas modalidades

Checklist de Verificación (Todas Aprobadas)
   1. Ejecución de Pipelines (t01_download_data.sh y t02_build_db.sh)
   2. Filas en Capa Raw: 304,258
   3. Filas en Capa Clean: 303,470
   4. Ejecución correcta de todas las celdas en los notebooks nb01_estructura_perfilado.ipynb y nb02_preguntas_visualizaciones.ipynb
   5. Generación de figuras a docs/imgs


## Limitaciones 

- Rango eléctrico y Elegibilidad CAFV desconocida: Más de la mitad de los registros tienen una eligibilidad desconocida y rango electrico de 0. Esto limita el análisis en estas areas.
- Solo Washington: La base proviene del registro estatal de Washington y, por lo tanto, la mayoria de los datos provienen de aqui y no permite comparar los datos de manera igual con otros estados. 
- Muchas variables geográficas: Las gráficas muestran un número relativamente poco de condados para evitar sobresaturación.
- Base constantemente actualizada: Se debe hacer todo el proceso desde la descarga de la base para generar gráficos actualizados de la base de datos.


## Uso de Inteligencia Artificial

Durante el proyecto final de la materia de Intro a la Programación para políticas públicas utilizamos Claude como asistente mediante chat. Lo usamos principalmente para entender mensajes de error de Git, duckDB, Python y la terminal. También fue usado para resolver dudas sobre la organización del código pues como parte de las correcciones creamos modulo.py para jalar las funciones y no estar repitiendo connect with duckdb. También fue usado en el apartado de gráficas del nb02 para corregir detalles estéticos pues en algunas se veían separadas las barras. Todo esto lo revisamos, adaptamos y verificamos a la hora de ejecutar por nosotros mismos y las decisiones como tal fueron enteramente tomadas por nosotros.