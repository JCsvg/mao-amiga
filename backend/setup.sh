#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
command -v psql >/dev/null || { echo "Instale o cliente PostgreSQL" >&2; exit 1; }

if [[ ! -e config.env && ! -v DB_PASSWORD ]]; then
    (
        umask 077
        set -C
        password=$(od -An -N32 -tx1 /dev/urandom | tr -d ' \n')
        while IFS= read -r line; do
            if [[ $line == DB_PASSWORD=* ]]; then
                line="DB_PASSWORD=$password"
            fi
            printf '%s\n' "$line"
        done < config.env.example > config.env
    )
fi
source ./config.sh
psql -X -h "$DB_HOST" -p "$DB_PORT" -U "${PGUSER:-postgres}" -d postgres -f src/setup-postgres.sql
for database in "$DB_NAME" "$DB_TEST_NAME"; do
    PGPASSWORD="$DB_PASSWORD" psql -X -w -h "$DB_HOST" -p "$DB_PORT" -U "$DB_USER" -d "$database" -c 'SELECT 1' >/dev/null
done
echo "Bancos disponíveis. Inicie a API com ./run.sh"
