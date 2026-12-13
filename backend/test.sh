#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ./config.sh
if [[ -n ${SPRING_DATASOURCE_URL:-} ]]; then
    echo "Desative SPRING_DATASOURCE_URL para usar o banco de testes" >&2
    exit 1
fi
cd src
exec ./mvnw test -Dspring.profiles.active=test
