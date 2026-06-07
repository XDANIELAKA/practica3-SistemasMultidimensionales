\echo '--- ESQUEMAS DISPONIBLES ---'
SELECT schema_name
FROM information_schema.schemata
WHERE schema_name IN ('olap', 'olap_snow', 'staging', 'meteo')
ORDER BY schema_name;


\echo '--- TABLAS DEL ESQUEMA OLAP ---'
SELECT table_schema, table_name
FROM information_schema.tables
WHERE table_schema = 'olap'
ORDER BY table_name;


\echo '--- TABLAS DEL ESQUEMA OLAP_SNOW ---'
SELECT table_schema, table_name
FROM information_schema.tables
WHERE table_schema = 'olap_snow'
ORDER BY table_name;


\echo '--- RECUENTO DE TABLAS PRINCIPALES OLAP ---'
SELECT 'olap.fact_reservas' AS tabla, COUNT(*) AS registros FROM olap.fact_reservas
UNION ALL
SELECT 'olap.fact_estancias', COUNT(*) FROM olap.fact_estancias
UNION ALL
SELECT 'olap.fact_servicios', COUNT(*) FROM olap.fact_servicios
UNION ALL
SELECT 'olap.dim_tiempo', COUNT(*) FROM olap.dim_tiempo
UNION ALL
SELECT 'olap.dim_hotel', COUNT(*) FROM olap.dim_hotel
UNION ALL
SELECT 'olap.dim_cliente', COUNT(*) FROM olap.dim_cliente
UNION ALL
SELECT 'olap.dim_tarifa', COUNT(*) FROM olap.dim_tarifa
UNION ALL
SELECT 'olap.dim_canal_reserva', COUNT(*) FROM olap.dim_canal_reserva
UNION ALL
SELECT 'olap.dim_habitacion', COUNT(*) FROM olap.dim_habitacion
UNION ALL
SELECT 'olap.dim_servicio', COUNT(*) FROM olap.dim_servicio;


\echo '--- COLUMNAS DE FACT_RESERVAS ---'
SELECT column_name, data_type
FROM information_schema.columns
WHERE table_schema = 'olap'
  AND table_name = 'fact_reservas'
ORDER BY ordinal_position;


\echo '--- COLUMNAS DE FACT_ESTANCIAS ---'
SELECT column_name, data_type
FROM information_schema.columns
WHERE table_schema = 'olap'
  AND table_name = 'fact_estancias'
ORDER BY ordinal_position;


\echo '--- COLUMNAS DE FACT_SERVICIOS ---'
SELECT column_name, data_type
FROM information_schema.columns
WHERE table_schema = 'olap'
  AND table_name = 'fact_servicios'
ORDER BY ordinal_position;