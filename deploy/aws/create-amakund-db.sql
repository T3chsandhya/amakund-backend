-- Amakund (beadworks) — isolated DB on shared EC2 Postgres. Replace CHANGE_ME before running.

CREATE USER amakund_app WITH PASSWORD 'CHANGE_ME_STRONG_PASSWORD';

CREATE DATABASE amakund
  OWNER amakund_app
  ENCODING 'UTF8'
  TEMPLATE template0;

\c amakund

GRANT ALL ON SCHEMA public TO amakund_app;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO amakund_app;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON SEQUENCES TO amakund_app;