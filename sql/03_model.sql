CREATE SCHEMA IF NOT EXISTS model;

--Qué condados tienen más vehículos? Cada linea es un condado y el número de vehículos eléctricos que tiene.
CREATE OR REPLACE TABLE model.vehiculos_por_condado AS
SELECT
    condado,
    COUNT(*) AS n_vehiculos
FROM clean.vehiculos_electricos
WHERE condado IS NOT NULL
GROUP BY condado
ORDER BY n_vehiculos DESC;


-- Cuántos vehículos eléctricos e híbridos hay en cada condado? Cada linea es un condado y el número de vehículos eléctricos e híbridos que tiene.
CREATE OR REPLACE TABLE model.tipo_por_condado AS
SELECT
    condado,
    tipo_vehiculo_electrico,
    COUNT(*) AS n_vehiculos
FROM clean.vehiculos_electricos
WHERE condado IS NOT NULL
GROUP BY condado, tipo_vehiculo_electrico
ORDER BY condado, tipo_vehiculo_electrico;


--Cuál modelo de carro tiene más rango eléctrico en promedio? Cada línea es un modelo y su rango eléctrico promedio.
CREATE OR REPLACE TABLE model.distancia_por_modelo AS
SELECT
    modelo,
    COUNT(*)                         AS n_vehiculos_con_rango,
    ROUND(AVG(rango_electrico), 1)   AS rango_promedio
FROM clean.vehiculos_electricos
WHERE rango_electrico > 0
GROUP BY modelo
ORDER BY rango_promedio DESC;


--Cuál fabricante produce la mayor cantidad de vehículos en cada condado? Cada línea es un condado y el número de vehículos que un fabricante produce en ese condado.
CREATE OR REPLACE TABLE model.fabricantes_presencia AS
SELECT
    condado,
    fabricante,
    COUNT(*) AS n_vehiculos
FROM clean.vehiculos_electricos
WHERE condado IS NOT NULL
GROUP BY condado, fabricante
ORDER BY condado, n_vehiculos DESC;

--Cuántos vehículos son elegibles como CAFV, en porcentaje en cada condado? Cada línea es un condado y el porcentaje de vehículos que son elegibles como CAFV.
CREATE OR REPLACE TABLE model.elegibilidad_cafv AS
SELECT
    condado,
    clean_arternative_fuel_eligibility,
    COUNT(*) AS n_vehiculos
FROM clean.vehiculos_electricos
WHERE condado IS NOT NULL AND clean_arternative_fuel_eligibility != 'Eligibility unknown as battery range has not been researched'
GROUP BY condado, clean_arternative_fuel_eligibility
ORDER BY condado, clean_arternative_fuel_eligibility;