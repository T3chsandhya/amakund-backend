-- ChairDekho (Amakund) — isolated DB on shared EC2 Postgres. Replace CHANGE_ME before running.

CREATE USER chairdekho_app WITH PASSWORD 'CHANGE_ME_STRONG_PASSWORD';

CREATE DATABASE chairdekho
  OWNER chairdekho_app
  ENCODING 'UTF8'
  TEMPLATE template0;

\c chairdekho

GRANT ALL ON SCHEMA public TO chairdekho_app;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO chairdekho_app;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON SEQUENCES TO chairdekho_app;