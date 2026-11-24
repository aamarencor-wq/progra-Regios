# progra-Regios

Nombre del equipo; Regios

## Equipo
- Armando Antonio Marenco Rodezno
- Josué De Jesús Escobosa Burgara

Descripción breve de la base de datos;
Por lo que se puede observar y hacer desde la terminal, esta es una base del total de vehículos eléctricos en el estado de Washington en Estados Unidos a través de varios años. En total, la base cuenta con 304,258 vehículos registrados. Las columnas de la base incluyen: el condado, ciudad, C.P., año, quién lo fabrica, si es un vehículo híbrido o eléctrico, su autonomía eléctrica, etc. 

Fuente de los datos;
https://data.wa.gov/api/views/f6w7-q2d2/rows.csv

# Tarea 4: De datos crudos a un reporte reproducible

## Fuente de datos

- **Nombre:** Electric Vehicle Population Data
- **Fuente:** Departamento de Licencias del estado de Washington (Washington State Department of Licensing), publicada en el portal de datos abiertos data.wa.gov.
- **Enlace de descarga:** https://data.wa.gov/api/views/f6w7-q2d2/rows.csv
- **Condiciones de uso:** datos de acceso público publicados en data.wa.gov. 
- **Fecha de descarga:** 19 de noviembre de 2026 (304,258 vehículos). La base se actualiza constantemente, por lo que una descarga posterior puede tener un número distinto de filas.


## Pregunta central

¿Cómo se distribuyen geográficamente los vehículos eléctricos y cómo se comparan sus características?

Preguntas específicas:

1. ¿Qué estados tienen más vehículos?
2. ¿Cuántos vehículos eléctricos e híbridos hay en cada estado?
3. ¿Cuál tipo de vehículo tiene más rango eléctrico en promedio?
4. ¿Cuál fabricante produce la mayor cantidad de vehículos?
5. ¿Cuántos vehículos son elegibles como CAFV, en porcentaje?

## Alcance

El análisis es descriptivo: cuenta y compara los vehículos eléctricos registrados según su estado, tipo, rango eléctrico, fabricante y elegibilidad CAFV. No incluye la fecha de registro ni las ventas, y no busca predecir la adopción de vehículos eléctricos.

## Unidad de observación

Cada fila es un vehículo eléctrico registrado en el Departamento de Licencias de Washington. La base tiene 304,258 filas y 304,258 valores distintos de `DOL Vehicle ID`, por lo que no hay registros duplicados. La columna `VIN (1-10)` podría tener duplicados pero es debido a que solo incluye los primeros 10 de los 17 caracteres del VIN (Vehicle Identification Number).

## Columnas utilizadas

| Columna original | Columna en clean | Descripción |
|---|---|---|
| State | estado | Estado donde está registrado el vehículo |
| Make | fabricante | Fabricante del vehículo |
| Model | modelo | Modelo del vehículo |
| Electric Vehicle Type | tipo_vehiculo_electrico | Eléctrico de batería (BEV) o híbrido enchufable (PHEV) |
| Clean Alternative Fuel Vehicle (CAFV) Eligibility | clean_arternative_fuel_eligibility | Elegibilidad como vehículo de combustible alternativo limpio |
| Electric Range | rango_electrico | Rango eléctrico en millas |

## Capas en DuckDB

| Capa | Script | Contenido | Filas |
|---|---|---|---|
| `raw` | `sql/01_raw.sql` | Los datos tal como se importaron, con todas las columnas como texto (`all_varchar = true`) | 304,258 |
| `clean` | `sql/02_clean.sql` | Las 6 columnas usadas, renombradas al español; el rango eléctrico como número entero | 304,258 |
| `model` | `sql/03_model.sql` | Una tabla por pregunta: `vehiculos_por_estado`, `tipo_por_estado`, `distancia_por_modelo`, `fabricantes_presencia` y `elegibilidad_cafv` | — |

## Decisiones de limpieza y advertencias de calidad

- No se eliminó ningún registro: `clean` tiene las mismas 304,258 filas que `raw`, y no hay duplicados.
- El rango eléctrico se mantuvo como un número entero. Las demás columnas se mantuvieron como texto porque son categorías.
- 200,807 vehículos eléctricos de batería (BEV) tienen rango 0, que no es un valor real. Probablemente indica que el rango no se ha investigado. Estos vehículos se conservaron en la elaboración del rango eléctrico promedio, por lo que ese promedio subestima el rango real.
- 303,470 vehículos (99.7%) están registrados en Washington y 788 en otros estados. Las comparaciones entre estados están sesgadas, porque la base proviene del registro de Washington.
- La base solo tiene el año del modelo, no la fecha de registro.


## Cómo reproducir el proyecto

Todos los comandos se ejecutan desde la raíz del repositorio.

1. Instalar las dependencias:

```bash
uv sync
```

2. Descargar los datos:

```bash
mkdir -p data/raw data/db
curl -L "https://data.wa.gov/api/views/f6w7-q2d2/rows.csv" -o data/raw/vehiculos_electricos.csv
```

3. Construir la base de DuckDB, en este orden y a partir de una base vacía:

```bash
duckdb data/db/vehiculos_electricos.duckdb -f sql/01_raw.sql
duckdb data/db/vehiculos_electricos.duckdb -f sql/02_clean.sql
duckdb data/db/vehiculos_electricos.duckdb -f sql/03_model.sql
```

4. Ejecutar los notebooks en orden, con el kernel del `.venv` del proyecto:
   - `notebooks/nb01_estructura_perfilado.ipynb`
   - `notebooks/nb02_preguntas_visualizaciones.ipynb`: este notebook regenera las figuras en `docs/imgs/`.

5. Renderizar el reporte:

```bash
quarto preview docs/reporte.qmd --port 13002
```

## Reporte

- **Archivo:** `docs/reporte.qmd`
- **Audiencia:** público general, es decir, personas interesadas en conocer cómo se distribuyen los vehículos eléctricos, sin conocimientos técnicos de análisis de datos.
- **Figuras publicadas:** `docs/imgs/p1_vehiculos_por_estado.png`, `docs/imgs/p2_tipo_por_estado.png`, `docs/imgs/p3_rango_por_tipo.png`, `docs/imgs/p4_fabricantes.png` y `docs/imgs/p5_elegibilidad_cafv.png`

### Interpretaciones principales

1. **Estados:** Washington concentra 303,470 de los 304,258 vehículos (99.7%); el siguiente estado, California, tiene 175. Esto refleja que la base proviene del registro de Washington, no que en otros estados haya pocos vehículos eléctricos.
2. **Tipo de vehículo:** 245,361 vehículos (80.6%) son eléctricos de batería (BEV) y 58,897 (19.4%) son híbridos enchufables (PHEV); por cada híbrido enchufable hay aproximadamente cuatro eléctricos puros.
3. **Rango eléctrico:** considerando todos los vehículos, incluidos los que tienen rango 0, los BEV tienen un rango promedio de aproximadamente 36 millas y los PHEV de aproximadamente 32 millas. Este promedio subestima el rango de los BEV, porque 200,807 de ellos tienen rango 0 (no investigado).
4. **Fabricantes:** Tesla tiene alrededor de 124,000 vehículos registrados, aproximadamente el 41% del total y cerca de seis veces más que el segundo lugar, Chevrolet. La base cuenta vehículos registrados, no producidos ni vendidos.
5. **Elegibilidad CAFV:** el ~26% de los vehículos es elegible, el ~8% no es elegible y el ~66% tiene elegibilidad desconocida porque su rango no se ha investigado. Por eso no se puede afirmar que la mayoría de los vehículos no califique.


## Reflexión

- **¿Qué fue lo más difícil?** Coordinar el trabajo en equipo en un mismo repositorio y la elaboración de los archivos .sql.
- **¿Qué hallazgo es más sólido y cuál más frágil?** El más sólido es la concentración de vehículos en Washington y el dominio de Tesla, porque son conteos directos sin datos faltantes. El más frágil es el rango eléctrico promedio y la elegibilidad CAFV, porque dos de cada tres vehículos no tienen su rango investigado.
- **¿Qué cambiaríamos con más tiempo?** Excluir los vehículos con rango 0 al calcular el rango promedio, y hacer un análisis exploratorio estatal al usar los condados o ciudades del estado de Washington, ya que la comparación entre estados está muy sesgada y los registros dependen del departamento de transporte del estado.
