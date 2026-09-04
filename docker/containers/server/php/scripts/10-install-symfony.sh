#!/bin/sh

set -eu

if [ ! -f "/var/www/composer.json" ]; then
    rm -rf "/tmp/symfony"
    composer create-project symfony/skeleton "/tmp/symfony" --no-interaction --no-progress --no-install
    cp -a "/tmp/symfony/." "/var/www/"
    rm -rf "/tmp/symfony"

    echo "Symfony was installed in /var/www/."
else
    echo "Symfony is already installed in /var/www/."
fi

chown -R www-data:www-data \
    "/var/www/var" \
    "/var/www/vendor"
