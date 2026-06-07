\echo '--- COLUMNAS DIMENSIONES OLAP ---'

SELECT table_schema, table_name, column_name, data_type
FROM information_schema.columns
WHERE table_schema = 'olap'
  AND table_name IN (
    'dim_tiempo',
    'dim_hotel',
    'dim_cliente',
    'dim_canal_reserva',
    'dim_tarifa',
    'dim_habitacion',
    'dim_servicio'
  )
ORDER BY table_name, ordinal_position;


\echo '--- COLUMNAS DIMENSIONES OLAP_SNOW ---'

SELECT table_schema, table_name, column_name, data_type
FROM information_schema.columns
WHERE table_schema = 'olap_snow'
  AND table_name IN (
    'dim_tiempo',
    'dim_hotel',
    'dim_geografia',
    'dim_cliente',
    'dim_canal_reserva',
    'dim_tarifa',
    'dim_habitacion',
    'dim_servicio',
    'dim_clima'
  )
ORDER BY table_name, ordinal_position;