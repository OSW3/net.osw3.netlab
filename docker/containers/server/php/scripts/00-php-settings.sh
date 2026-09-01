#!/bin/bash
## ========================================================================
## PHP Settings
## ========================================================================

## Set strict mode
set -euo pipefail

# -----------------------------
# Timezone
# -----------------------------
ln -snf /usr/share/zoneinfo/${APP_TIMEZONE} /etc/localtime && echo ${APP_TIMEZONE} > /etc/timezone
echo "date.timezone=${APP_TIMEZONE}" > /usr/local/etc/php/conf.d/timezone.ini


# -----------------------------
# Memory and execution limits
# -----------------------------
echo "memory_limit = ${SERVER_MEMORY_LIMIT}" > /usr/local/etc/php/conf.d/memory.ini \
 && echo "upload_max_filesize = ${SERVER_UPLOAD_MAX_FILESIZE}" >> /usr/local/etc/php/conf.d/memory.ini \
 && echo "post_max_size = ${SERVER_UPLOAD_MAX_FILESIZE}" >> /usr/local/etc/php/conf.d/memory.ini \
 && echo "max_execution_time = ${SERVER_MAX_EXECUTION_TIME}" >> /usr/local/etc/php/conf.d/memory.ini


# -----------------------------
# Logging
# -----------------------------
echo "error_log = /proc/self/fd/2" > /usr/local/etc/php/conf.d/logging.ini


# -----------------------------
# OPCache
# -----------------------------
echo "opcache.enable=1" > /usr/local/etc/php/conf.d/opcache.ini \
 && echo "opcache.memory_consumption=256" >> /usr/local/etc/php/conf.d/opcache.ini \
 && echo "opcache.interned_strings_buffer=16" >> /usr/local/etc/php/conf.d/opcache.ini \
 && echo "opcache.max_accelerated_files=20000" >> /usr/local/etc/php/conf.d/opcache.ini

if [ "$APP_ENV" = "prod" ]; then \
  echo "opcache.validate_timestamps=0" >> /usr/local/etc/php/conf.d/opcache.ini ; \
  echo "opcache.revalidate_freq=0" >> /usr/local/etc/php/conf.d/opcache.ini ; \
else \
  echo "opcache.validate_timestamps=1" >> /usr/local/etc/php/conf.d/opcache.ini ; \
  echo "opcache.revalidate_freq=1" >> /usr/local/etc/php/conf.d/opcache.ini ; \
fi


# -----------------------------
# PHP exposure / security
# -----------------------------
echo "expose_php=Off" > /usr/local/etc/php/conf.d/security.ini

if [ "$APP_ENV" = "prod" ]; then \
  echo "disable_functions = exec,passthru,shell_exec,system" >> /usr/local/etc/php/conf.d/security.ini ; \
fi
