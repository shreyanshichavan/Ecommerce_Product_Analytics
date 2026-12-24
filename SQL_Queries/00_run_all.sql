\set ON_ERROR_STOP on

\echo 'Running Business KPIs'
\ir 02_business_kpis.sql

\echo 'Running Product Analysis'
\ir 03_product_analysis.sql

\echo 'Running Funnel Analysis'
\ir 04_funnel_analysis.sql

\echo 'Running Retention Analysis'
\ir 05_retention_analysis.sql

\echo 'Running AB Testing'
\ir 06_ab_testing.sql

\echo 'Running Traffic Analysis'
\ir 07_traffic_analysis.sql

\echo 'All analysis queries completed'