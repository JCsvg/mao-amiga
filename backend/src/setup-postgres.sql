\set ON_ERROR_STOP on
\getenv app_user DB_USER
\getenv app_password DB_PASSWORD
\getenv app_db DB_NAME
\getenv test_db DB_TEST_NAME

SELECT NOT EXISTS (SELECT FROM pg_roles WHERE rolname = :'app_user') AS new_role \gset
\if :new_role
    CREATE ROLE :"app_user" LOGIN PASSWORD :'app_password';
\endif
\unset app_password

SELECT format('CREATE DATABASE %I OWNER %I', db, :'app_user')
FROM (VALUES (:'app_db'), (:'test_db')) AS requested(db)
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = db)
\gexec
