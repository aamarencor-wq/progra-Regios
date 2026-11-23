CREATE SCHEMA IF NOT EXISTS model;

--Qué estados tienen más vehículos? Cada linea es un estado y el número de vehículos eléctricos que tiene.
CREATE OR REPLACE TABLE model.vehiculos_por_estado AS
SELECT
    estado,
    COUNT(*) AS n_vehiculos
FROM clean.vehiculos_electricos
WHERE estado IS NOT NULL
GROUP BY estado
ORDER BY n_vehiculos DESC;


-- Cuántos vehículos eléctricos e híbridos hay en cada estado? Cada linea es un estado y el número de vehículos eléctricos e híbridos que tiene.
CREATE OR REPLACE TABLE model.tipo_por_estado AS
SELECT
    estado,
    tipo_vehiculo_electrico,
    COUNT(*) AS n_vehiculos
FROM clean.vehiculos_electricos
WHERE estado IS NOT NULL AND tipo_vehiculo_electrico IS NOT NULL
GROUP BY estado, tipo_vehiculo_electrico
ORDER BY estado, tipo_vehiculo_electrico;


--Cuál tipo de vehículo tiene más rango eléctrico en promedio? Cada línea es un tipo de vehículo y su rango eléctrico promedio.
CREATE OR REPLACE TABLE model.distancia_por_modelo AS
SELECT
    tipo_vehiculo_electrico,
    COUNT(*)                         AS n_vehiculos_con_rango,
    ROUND(AVG(rango_electrico), 1)   AS rango_promedio
FROM clean.vehiculos_electricos
WHERE rango_electrico IS NOT NULL
GROUP BY tipo_vehiculo_electrico
ORDER BY rango_promedio DESC;


--Cuál fabricante produce la mayor cantidad de vehículos? Cada línea es un fabricante y el número de vehículos que produce.
CREATE OR REPLACE TABLE model.fabricantes_presencia AS
SELECT
    fabricante,
    COUNT(*) AS n_vehiculos
FROM clean.vehiculos_electricos
GROUP BY fabricante
ORDER BY n_vehiculos DESC;

--Cuántos vehículos son elegibles como CAFV, en porcentaje? Cada línea es el número de vehículos que son elegibles como CAFV.
CREATE OR REPLACE TABLE model.elegibilidad_cafv AS
SELECT
    clean_arternative_fuel_eligibility,
    COUNT(*) AS n_vehiculos
FROM clean.vehiculos_electricos
GROUP BY clean_arternative_fuel_eligibility
ORDER BY clean_arternative_fuel_eligibility;