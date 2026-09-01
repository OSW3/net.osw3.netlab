#!/bin/sh

set -eu

PROJECT_DIR="/var/www"
TEMP_DIR="/tmp/job-minute-symfony"

if [ ! -f "${PROJECT_DIR}/composer.json" ]; then
    rm -rf "${TEMP_DIR}"

    composer create-project symfony/skeleton "${TEMP_DIR}"
    # composer --working-dir="${TEMP_DIR}" require webapp

    cp -a "${TEMP_DIR}/." "${PROJECT_DIR}/"
    rm -rf "${TEMP_DIR}"

    echo "Symfony was installed in ${PROJECT_DIR}."
else
    echo "Symfony is already installed in ${PROJECT_DIR}."
fi

chown -R www-data:www-data \
    "${PROJECT_DIR}/var" \
    "${PROJECT_DIR}/vendor"
