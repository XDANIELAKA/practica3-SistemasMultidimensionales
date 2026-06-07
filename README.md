# Práctica 3 - Sistemas Multidimensionales

---

## Royal Whisper Resorts

Este repositorio contiene el desarrollo de la Práctica 3 de la asignatura **Sistemas Multidimensionales** de la **Universidad de Granada**, centrada en la explotación final de un **Data Warehouse** mediante consultas analíticas multidimensionales, optimización de consultas OLAP y construcción de dashboards con una herramienta de **Business Intelligence**.

El trabajo continúa la empresa ficticia desarrollada en prácticas anteriores, **Royal Whisper Resorts**, una cadena hotelera orientada al análisis de reservas, estancias, clientes, hoteles, tarifas, canales de reserva y servicios complementarios.

En esta tercera práctica se parte del sistema analítico ya construido y cargado en PostgreSQL. El objetivo ya no es diseñar el modelo dimensional ni implementar procesos ETL, sino explotar el almacén de datos mediante consultas analíticas, estudiar su rendimiento, aplicar optimizaciones y visualizar los resultados en **Metabase**.

---

## Objetivo

Esta práctica se orienta a la fase final de explotación del almacén de datos. Para ello, se formulan consultas analíticas reales sobre el Data Warehouse de **Royal Whisper Resorts**, se analizan sus planes de ejecución y se construye un dashboard ejecutivo para facilitar la toma de decisiones.

El objetivo principal es recorrer el ciclo completo de explotación analítica:

```text
pregunta de negocio → consulta OLAP → análisis del plan → optimización → visualización BI
```

A partir de las preguntas de negocio definidas en la Práctica 1, se han desarrollado consultas SQL sobre el esquema estrella `olap`, utilizando tablas de hechos y dimensiones para analizar reservas, ingresos, ocupación, mercados emisores, tarifas y servicios complementarios.

Posteriormente, se ha estudiado el rendimiento de las consultas mediante `EXPLAIN` y `EXPLAIN ANALYZE`. Primero se revisan los planes estimados y después se miden los tiempos reales de ejecución. A partir de ese análisis se aplican técnicas de optimización, como la creación de índices sobre claves de unión y el uso de una vista materializada para una consulta agregada recurrente.

Finalmente, los resultados del Data Warehouse se explotan visualmente mediante **Metabase**, conectado a PostgreSQL a través de Docker. El dashboard final incluye KPIs, visualizaciones y filtros interactivos orientados al análisis del rendimiento hotelero.

---

## Contenido del proyecto

El trabajo se ha estructurado en tres hitos.

En el **Hito 1** se formulan y ejecutan consultas analíticas multidimensionales sobre el esquema estrella `olap`. Las consultas responden a preguntas de negocio relacionadas con la evolución de reservas e ingresos, la ocupación por tipo de habitación, los mercados emisores, el rendimiento de tarifas y paquetes turísticos, y el consumo de servicios complementarios. Todas las consultas utilizan tablas de hechos, dimensiones, agregaciones y operaciones OLAP como `roll up`, `drill down`, `slice` y `dice`.

En el **Hito 2** se analiza el rendimiento de las consultas mediante planes de ejecución. Primero se utiliza `EXPLAIN` para revisar el plan estimado por PostgreSQL y después `EXPLAIN ANALYZE` para obtener tiempos reales de ejecución. A partir del diagnóstico se crean índices sobre claves de unión frecuentes y una vista materializada para optimizar la consulta de evolución de reservas e ingresos por trimestre, hotel y canal de reserva.

En el **Hito 3** se construye un dashboard en **Metabase** conectado al Data Warehouse en PostgreSQL. El panel incluye indicadores principales, gráficos analíticos y filtros interactivos. Su objetivo es transformar las consultas OLAP en visualizaciones comprensibles para apoyar la toma de decisiones de negocio en **Royal Whisper Resorts**.

---

## Estructura del repositorio

La estructura principal del repositorio es la siguiente:

```text
.
├── README.md
│
├── benchmarking/
│   ├── hito2_baseline_explain.txt
│   └── hito2_optimized_explain.txt
│
├── docs/
│   ├── P3.pdf
│   ├── practica3_SM.pdf
│   └── images/
│       ├── dashboard_parte1.png
│       ├── dashboard_parte2.png
│       ├── indices_creados.png
│       ├── q1_evolucion_reservas_ingresos.png
│       ├── q1_explain_baseline.png
│       ├── q1_explain_optimizada_mv.png
│       ├── q2_ocupacion_habitaciones.png
│       ├── q3_mercados_emisores.png
│       ├── q4_tarifas_paquetes.png
│       ├── q5_servicios_complementarios.png
│       └── vista_materializada_q1.png
│
└── sql/
    ├── 00_check_estado_dw.sql
    ├── 00b_check_columnas_dimensiones.sql
    ├── 01_hito1_consultas_analiticas.sql
    ├── 02_hito2_explain_baseline.sql
    ├── 03_hito2_optimizaciones.sql
    └── 03_hito2_explain_optimized.sql
```

---

## Tecnologías

Para realizar el proyecto se ha utilizado:

* **PostgreSQL**
* **SQL**
* **EXPLAIN**
* **EXPLAIN ANALYZE**
* **Índices**
* **Vistas materializadas**
* **Metabase**
* **Docker**
* **Overleaf / LaTeX** para la memoria técnica
* Sistema operativo **Ubuntu**
* **Git y GitHub** para el control de versiones

---

## Consultas analíticas implementadas

El archivo `sql/01_hito1_consultas_analiticas.sql` contiene las consultas OLAP desarrolladas para responder a las preguntas de negocio principales.

Las consultas implementadas son:

```text
Q1. Evolución de reservas e ingresos por hotel, canal y trimestre.
Q2. Ocupación por hotel, temporada y tipo de habitación.
Q3. Análisis de mercados emisores por reservas, ingresos y cancelaciones.
Q4. Rendimiento comercial por tarifa, paquete y temporada.
Q5. Servicios complementarios por hotel, categoría de servicio y tipo de cliente.
```

Estas consultas trabajan sobre el esquema estrella `olap`, utilizando tablas como `fact_reservas`, `fact_estancias`, `fact_servicios`, `dim_tiempo`, `dim_hotel`, `dim_cliente`, `dim_tarifa`, `dim_habitacion`, `dim_canal_reserva` y `dim_servicio`.

Un ejemplo de ejecución es:

```bash
psql -h localhost -U postgres -d royal_whisper_sm \
  -f sql/01_hito1_consultas_analiticas.sql
```

---

## Optimización de consultas

El rendimiento de las consultas se ha analizado mediante `EXPLAIN` y `EXPLAIN ANALYZE`.

El archivo `sql/02_hito2_explain_baseline.sql` contiene la medición inicial de las consultas antes de aplicar optimizaciones.

El archivo `sql/03_hito2_optimizaciones.sql` incluye la creación de índices sobre claves de unión frecuentes y la creación de una vista materializada para la consulta Q1.

El archivo `sql/03_hito2_explain_optimized.sql` contiene la medición posterior a la optimización.

Los resultados textuales de los planes de ejecución se almacenan en la carpeta `benchmarking/`.

Ejemplo de ejecución del baseline:

```bash
psql -h localhost -U postgres -d royal_whisper_sm \
  -f sql/02_hito2_explain_baseline.sql | tee benchmarking/hito2_baseline_explain.txt
```

Ejemplo de ejecución tras optimizar:

```bash
psql -h localhost -U postgres -d royal_whisper_sm \
  -f sql/03_hito2_explain_optimized.sql | tee benchmarking/hito2_optimized_explain.txt
```

---

## Dashboard en Metabase

La explotación visual del Data Warehouse se ha realizado con **Metabase**, ejecutado mediante Docker y conectado a la base de datos PostgreSQL `royal_whisper_sm`.

El dashboard final incluye KPIs y visualizaciones relacionadas con:

```text
total de reservas
ingresos por reservas
ingresos por servicios complementarios
evolución de ingresos por trimestre
reservas por canal de reserva
ocupación por tipo de habitación y temporada
servicios complementarios por categoría y tipo de cliente
```

Además, se han incorporado filtros interactivos como estado de reserva, canal de reserva y tipo de habitación. Estos filtros permiten analizar subconjuntos del Data Warehouse y representan operaciones OLAP como `slice` y `dice`.

Para arrancar Metabase:

```bash
docker start metabase
```

Después se accede desde el navegador:

```text
http://localhost:3000
```

Para detener Metabase:

```bash
docker stop metabase
```

---

## Resultado final

El proyecto demuestra cómo una empresa hotelera puede explotar un Data Warehouse corporativo mediante consultas analíticas, técnicas de optimización y herramientas de Business Intelligence.

En el caso de **Royal Whisper Resorts**, la práctica permite analizar el comportamiento de las reservas, los ingresos, la ocupación hotelera, los mercados emisores, las tarifas y los servicios complementarios. Además, la optimización mediante índices y vistas materializadas permite reflexionar sobre el rendimiento de las consultas OLAP y sobre las decisiones que tomaría PostgreSQL en función del volumen de datos.

La fase final con **Metabase** convierte el sistema multidimensional en una herramienta visual e interactiva, facilitando que los datos integrados en el Data Warehouse puedan utilizarse para apoyar decisiones estratégicas y operativas.
