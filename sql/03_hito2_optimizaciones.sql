\echo '--- OPTIMIZACION 1: INDICES SOBRE CLAVES DE UNION FRECUENTES ---'

CREATE INDEX IF NOT EXISTS idx_fact_reservas_tiempo_hotel_canal
ON olap.fact_reservas (tiempo_sk, hotel_sk, canal_reserva_sk);

CREATE INDEX IF NOT EXISTS idx_fact_reservas_cliente
ON olap.fact_reservas (cliente_sk);

CREATE INDEX IF NOT EXISTS idx_fact_reservas_tarifa
ON olap.fact_reservas (tarifa_sk);

CREATE INDEX IF NOT EXISTS idx_fact_estancias_hotel_habitacion_tarifa
ON olap.fact_estancias (hotel_sk, habitacion_sk, tarifa_sk);

CREATE INDEX IF NOT EXISTS idx_fact_servicios_hotel_servicio_cliente
ON olap.fact_servicios (hotel_sk, servicio_sk, cliente_sk);


\echo '--- OPTIMIZACION 2: VISTA MATERIALIZADA PARA Q1 ---'

DROP MATERIALIZED VIEW IF EXISTS olap.mv_reservas_trimestre_hotel_canal;

CREATE MATERIALIZED VIEW olap.mv_reservas_trimestre_hotel_canal AS
SELECT
    t.anio,
    t.trimestre,
    h.nombre_hotel,
    c.nombre_canal,
    COUNT(*) AS total_reservas,
    ROUND(SUM(f.importe_reserva), 2) AS ingresos_reserva,
    SUM(CASE WHEN f.cancelada THEN 1 ELSE 0 END) AS reservas_canceladas,
    ROUND(
        100.0 * SUM(CASE WHEN f.cancelada THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS tasa_cancelacion_pct
FROM olap.fact_reservas f
JOIN olap.dim_tiempo t
    ON f.tiempo_sk = t.tiempo_sk
JOIN olap.dim_hotel h
    ON f.hotel_sk = h.hotel_sk
JOIN olap.dim_canal_reserva c
    ON f.canal_reserva_sk = c.canal_reserva_sk
GROUP BY
    t.anio,
    t.trimestre,
    h.nombre_hotel,
    c.nombre_canal;

CREATE INDEX IF NOT EXISTS idx_mv_reservas_trimestre_hotel_canal
ON olap.mv_reservas_trimestre_hotel_canal
(anio, trimestre, nombre_hotel, nombre_canal);


\echo '--- ACTUALIZACION DE ESTADISTICAS ---'

ANALYZE olap.fact_reservas;
ANALYZE olap.fact_estancias;
ANALYZE olap.fact_servicios;
ANALYZE olap.mv_reservas_trimestre_hotel_canal;