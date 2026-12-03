CREATE SCHEMA IF NOT EXISTS clean;

CREATE OR REPLACE TABLE clean.vehiculos_electricos AS
SELECT
    "State"::VARCHAR AS estado,
    "County"::VARCHAR AS condado,
    "Make"::VARCHAR AS fabricante,
    "Model"::VARCHAR AS modelo,
    "Electric Vehicle Type"::VARCHAR AS tipo_vehiculo_electrico,
    "Clean Alternative Fuel Vehicle (CAFV) Eligibility"::VARCHAR AS clean_arternative_fuel_eligibility,
    "Electric Range"::INTEGER AS rango_electrico
FROM raw.vehiculos_electricos
WHERE "State" = 'WA';