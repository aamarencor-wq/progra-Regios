-- Capa model: tablas preparadas para responder cada pregunta del análisis.
-- Todas se construyen a partir de clean.vehiculos_electricos.
CREATE SCHEMA IF NOT EXISTS model;

-- P1. ¿Qué condados de Washington tienen más vehículos?
-- Una fila = un condado de WA y su total de vehículos.
CREATE OR REPLACE TABLE model.vehiculos_por_condado AS
SELECT
    condado,
    COUNT(*) AS n_vehiculos
FROM clean.vehiculos_electricos
WHERE es_wa AND condado IS NOT NULL
GROUP BY condado
ORDER BY n_vehiculos DESC;

-- P2. ¿Cuántos BEV y PHEV hay en cada condado de Washington?
-- Una fila = un condado y un tipo de vehículo.
CREATE OR REPLACE TABLE model.tipo_por_condado AS
SELECT
    condado,
    tipo_vehiculo_electrico,
    COUNT(*) AS n_vehiculos
FROM clean.vehiculos_electricos
WHERE es_wa AND condado IS NOT NULL
GROUP BY condado, tipo_vehiculo_electrico
ORDER BY condado, tipo_vehiculo_electrico;

-- P3. ¿Cómo se distribuye la autonomía promedio por modelo según el tipo?
-- Una fila = un modelo (fabricante + modelo + tipo) con autonomía conocida.
-- Solo usa vehículos con autonomía registrada (rango_electrico no nulo).
CREATE OR REPLACE TABLE model.autonomia_por_modelo AS
SELECT
    fabricante,
    modelo,
    tipo_vehiculo_electrico,
    COUNT(*)                         AS n_vehiculos,
    ROUND(AVG(rango_electrico), 1)   AS rango_promedio_millas
FROM clean.vehiculos_electricos
WHERE rango_electrico IS NOT NULL
GROUP BY fabricante, modelo, tipo_vehiculo_electrico
ORDER BY rango_promedio_millas DESC;

-- P4. ¿Qué fabricantes tienen más vehículos y de qué tipo?
-- Una fila = un fabricante y un tipo de vehículo.
CREATE OR REPLACE TABLE model.fabricantes_por_tipo AS
SELECT
    fabricante,
    tipo_vehiculo_electrico,
    COUNT(*) AS n_vehiculos
FROM clean.vehiculos_electricos
GROUP BY fabricante, tipo_vehiculo_electrico
ORDER BY n_vehiculos DESC;

-- P5. ¿Cuántos vehículos son elegibles como CAFV, por tipo?
-- Una fila = una categoría de elegibilidad y un tipo de vehículo.
CREATE OR REPLACE TABLE model.elegibilidad_cafv AS
SELECT
    elegibilidad_cafv,
    tipo_vehiculo_electrico,
    COUNT(*) AS n_vehiculos
FROM clean.vehiculos_electricos
GROUP BY elegibilidad_cafv, tipo_vehiculo_electrico
ORDER BY elegibilidad_cafv, tipo_vehiculo_electrico;