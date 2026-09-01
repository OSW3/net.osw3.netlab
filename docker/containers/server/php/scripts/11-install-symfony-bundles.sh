#!/usr/bin/env bash

set -eu

APP_DIR="${APP_WORKDIR:-/var/www}"

## Bundles permanents
BUNDLES=(
    "stof/doctrine-extensions-bundle"
    "doctrine/orm"
    "doctrine/doctrine-bundle"
    "symfony/serializer-pack"
)

## Bundles de développement
DEV_BUNDLES=(
    "symfony/maker-bundle"
    "symfony/profiler-pack"
    "doctrine/doctrine-fixtures-bundle"
)





if [ ! -f "${APP_DIR}/composer.json" ]; then
    echo "Impossible d’installer les bundles : composer.json absent."
    exit 1
fi

install_bundle() {
    PACKAGE="$1"

    if composer --working-dir="${APP_DIR}" show "${PACKAGE}" >/dev/null 2>&1; then
        echo "${PACKAGE} est déjà installé."
        return
    fi

    echo "Installation de ${PACKAGE}..."

    composer \
        --working-dir="${APP_DIR}" \
        require "${PACKAGE}" \
        --no-interaction
}

install_dev_bundle() {
    PACKAGE="$1"

    if composer --working-dir="${APP_DIR}" show "${PACKAGE}" >/dev/null 2>&1; then
        echo "${PACKAGE} est déjà installé."
        return
    fi

    echo "Installation de ${PACKAGE} en développement..."

    composer \
        --working-dir="${APP_DIR}" \
        require --dev "${PACKAGE}" \
        --no-interaction
}




## Bundles permanents
# install_bundle "stof/doctrine-extensions-bundle"
for bundle in "${BUNDLES[@]}"; do
    install_bundle "$bundle"
done

## Bundles DEV
# install_dev_bundle "symfony/maker-bundle"
for bundle in "${DEV_BUNDLES[@]}"; do
    install_dev_bundle "$bundle"
done


