\echo '--- Q1: Evolución de reservas e ingresos por hotel, canal y trimestre ---'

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
    c.nombre_canal
ORDER BY
    t.anio,
    t.trimestre,
    h.nombre_hotel,
    c.nombre_canal;


\echo '--- Q2: Ocupación por hotel, temporada y tipo de habitación ---'

SELECT
    h.nombre_hotel,
    ta.nombre_temporada,
    hb.tipo_habitacion,
    COUNT(*) AS total_estancias,
    SUM(f.noches_ocupadas) AS total_noches_ocupadas,
    ROUND(SUM(f.ingreso_alojamiento), 2) AS ingresos_alojamiento,
    ROUND(
        SUM(f.ingreso_alojamiento) / NULLIF(SUM(f.noches_ocupadas), 0),
        2
    ) AS ingreso_medio_por_noche
FROM olap.fact_estancias f
JOIN olap.dim_hotel h
    ON f.hotel_sk = h.hotel_sk
JOIN olap.dim_habitacion hb
    ON f.habitacion_sk = hb.habitacion_sk
JOIN olap.dim_tarifa ta
    ON f.tarifa_sk = ta.tarifa_sk
GROUP BY
    h.nombre_hotel,
    ta.nombre_temporada,
    hb.tipo_habitacion
ORDER BY
    total_noches_ocupadas DESC,
    ingresos_alojamiento DESC;


\echo '--- Q3: Análisis de mercados emisores por reservas, ingresos y cancelaciones ---'

SELECT
    c.pais,
    c.tipo_cliente,
    COUNT(*) AS total_reservas,
    ROUND(SUM(f.importe_reserva), 2) AS ingresos_reserva,
    ROUND(AVG(f.importe_reserva), 2) AS ingreso_medio_reserva,
    SUM(CASE WHEN f.cancelada THEN 1 ELSE 0 END) AS reservas_canceladas,
    ROUND(
        100.0 * SUM(CASE WHEN f.cancelada THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS tasa_cancelacion_pct
FROM olap.fact_reservas f
JOIN olap.dim_cliente c
    ON f.cliente_sk = c.cliente_sk
GROUP BY
    c.pais,
    c.tipo_cliente
ORDER BY
    ingresos_reserva DESC,
    tasa_cancelacion_pct ASC;


\echo '--- Q4: Rendimiento comercial por tarifa, paquete y temporada ---'

SELECT
    ta.nombre_temporada,
    ta.tipo_pension,
    ta.paquete_contratado,
    COUNT(*) AS total_reservas,
    ROUND(SUM(f.importe_reserva), 2) AS ingresos_reserva,
    ROUND(AVG(f.importe_reserva), 2) AS ingreso_medio_reserva,
    SUM(CASE WHEN f.cancelada THEN 1 ELSE 0 END) AS reservas_canceladas,
    ROUND(
        100.0 * SUM(CASE WHEN f.cancelada THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS tasa_cancelacion_pct
FROM olap.fact_reservas f
JOIN olap.dim_tarifa ta
    ON f.tarifa_sk = ta.tarifa_sk
GROUP BY
    ta.nombre_temporada,
    ta.tipo_pension,
    ta.paquete_contratado
ORDER BY
    ingresos_reserva DESC,
    tasa_cancelacion_pct ASC;


\echo '--- Q5: Servicios complementarios por hotel, categoría de servicio y tipo de cliente ---'

SELECT
    h.nombre_hotel,
    s.categoria_servicio,
    s.nombre_servicio,
    c.tipo_cliente,
    COUNT(*) AS total_consumos,
    SUM(f.cantidad) AS unidades_consumidas,
    ROUND(SUM(f.importe_servicio), 2) AS ingresos_servicios,
    ROUND(AVG(f.importe_servicio), 2) AS ingreso_medio_consumo
FROM olap.fact_servicios f
JOIN olap.dim_hotel h
    ON f.hotel_sk = h.hotel_sk
JOIN olap.dim_servicio s
    ON f.servicio_sk = s.servicio_sk
JOIN olap.dim_cliente c
    ON f.cliente_sk = c.cliente_sk
GROUP BY
    h.nombre_hotel,
    s.categoria_servicio,
    s.nombre_servicio,
    c.tipo_cliente
ORDER BY
    ingresos_servicios DESC,
    unidades_consumidas DESC;