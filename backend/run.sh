#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ./config.sh
cd src
exec ./mvnw spring-boot:run
