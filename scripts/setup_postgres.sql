-- Amakund — PostgreSQL setup (run as superuser postgres)

DO $$
BEGIN
  IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'amakund') THEN
    CREATE ROLE amakund WITH LOGIN PASSWORD 'amakund';
  ELSE
    ALTER ROLE amakund WITH LOGIN PASSWORD 'amakund';
  END IF;
END
$$;

SELECT 'CREATE DATABASE amakund OWNER amakund'
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'amakund')\gexec

GRANT ALL PRIVILEGES ON DATABASE amakund TO amakund;