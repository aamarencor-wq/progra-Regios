-- Capa clean: nombres en español, tipos adecuados y reglas de calidad documentadas.
CREATE SCHEMA IF NOT EXISTS clean;

CREATE OR REPLACE TABLE clean.vehiculos_electricos AS
SELECT
    TRY_CAST("DOL Vehicle ID" AS BIGINT)            AS id_vehiculo,
    NULLIF(TRIM("County"), '')                       AS condado,
    NULLIF(TRIM("City"), '')                         AS ciudad,
    NULLIF(TRIM("State"), '')                        AS estado,
    -- Se conservan los vehículos fuera de WA (788 en raw) y se marcan.
    COALESCE(TRIM("State") = 'WA', FALSE)            AS es_wa,
    TRY_CAST("Model Year" AS SMALLINT)               AS anio_modelo,
    UPPER(TRIM("Make"))                              AS fabricante,
    UPPER(TRIM("Model"))                             AS modelo,
    CASE
        WHEN "Electric Vehicle Type" LIKE '%(BEV)%'  THEN 'BEV'
        WHEN "Electric Vehicle Type" LIKE '%(PHEV)%' THEN 'PHEV'
    END                                              AS tipo_vehiculo_electrico,
    CASE
        WHEN "Clean Alternative Fuel Vehicle (CAFV) Eligibility" LIKE 'Clean Alternative Fuel Vehicle Eligible%' THEN 'Elegible'
        WHEN "Clean Alternative Fuel Vehicle (CAFV) Eligibility" LIKE 'Not eligible%'                           THEN 'No elegible'
        WHEN "Clean Alternative Fuel Vehicle (CAFV) Eligibility" LIKE 'Eligibility unknown%'                    THEN 'Desconocido'
    END                                              AS elegibilidad_cafv,
    -- Autonomía en millas. El 0 indica que no se ha investigado, no una autonomía real:
    -- se convierte en NULL para no sesgar promedios.
    NULLIF(TRY_CAST("Electric Range" AS INTEGER), 0) AS rango_electrico,
    NULLIF(TRIM("Postal Code"), '')                  AS codigo_postal,
    NULLIF(TRIM("Electric Utility"), '')             AS compania_electrica
FROM raw.vehiculos_electricos;