#!/bin/bash
## ========================================================================
## Generate .env File Script
## ========================================================================

## Set strict mode
set -euo pipefail


## -----------------------------
## Input Parameters
## -----------------------------

# ENV_FILE="${1:?Missing .env target path}"
# APP_NAME="${2:?Missing APP_NAME}"
# APP_URI="${3:?Missing APP_URI}"
# APP_ENV="${4:?Missing APP_ENV}"
# APP_DEBUG="${5:?Missing APP_DEBUG}"
# APP_SECRET="${6:?Missing APP_SECRET}"
# DATABASE_PREFIX="${7:?Missing DATABASE_PREFIX}"
# DATABASE_HOST="${8:?Missing DATABASE_HOST}"
# DATABASE_PORT="${9:?Missing DATABASE_PORT}"
# DATABASE_NAME="${10:?Missing DATABASE_NAME}"
# DATABASE_USER="${11:?Missing DATABASE_USER}"
# DATABASE_PASSWORD="${12:?Missing DATABASE_PASSWORD}"
# TRUSTED_PROXIES="${13:?Missing TRUSTED_PROXIES}"

## -----------------------------
## Generate .env File
## -----------------------------

cat > "${APP_WORKDIR:-/var/www}/env.txt" << EOF
## ========================================================================
## ${APP_NAME} - ${APP_ENV} Environment Configuration
## Generated at $(date -u +"%Y-%m-%d %H:%M:%S UTC")
## ========================================================================

## =============================
## Application settings.
## =============================

# The application environment (e.g., dev, prod).
APP_ENV=${APP_ENV:-dev}

# The application debug mode (true or false).
APP_DEBUG=${APP_DEBUG:-false}

# The application secret key used for cryptographic operations.
APP_SECRET=${APP_SECRET:-change-me}



## =============================
## Proxy settings.
## =============================

# The trusted proxies for the application. This is used to determine which proxies are trusted to forward client information.
TRUSTED_PROXIES=${TRUSTED_PROXIES:-null}



## =============================
## Database configuration
## =============================

# The database connection prefix (e.g., mysql, pgsql).
DATABASE_PREFIX=${DATABASE_PREFIX:-prefix_}

# The database connection URL. This is used by the application to connect to the database.
DATABASE_URL=${DATABASE_URL:-null}



## =============================
## Router settings.
## =============================

# Default URI for the application. This is used by the router to generate URLs.
DEFAULT_URI=${APP_URI}



## =============================
## Mailer configuration
## =============================

# The email address used as the sender for outgoing emails.
MAILER_FROM=${MAILER_FROM:-null}

# The email address used as the reply-to for outgoing emails.
MAILER_REPLY_TO=${MAILER_REPLY_TO:-null}

# The name used as the sender for outgoing emails.
MAILER_NAME=${MAILER_NAME:-null}

# The mailer DSN (Data Source Name) for sending emails. This defines the protocol and connection details for the mailer service.
MAILER_DSN=${MAILER_DSN:-null://null}



## =============================
## Symfony UX Components configuration
## =============================

# The CSS obfuscation feature is used to obfuscate CSS class names for security and performance reasons.
CSS_OBFUSCATION_ENABLED=${CSS_OBFUSCATION_ENABLED:-false}

# The CSS obfuscation mapping file path. This file contains the mapping of original class names to obfuscated class names.
CSS_OBFUSCATION_MAPPING=${CSS_OBFUSCATION_MAPPING:-null}

EOF







## -----------------------------
## Set Secure Permissions
## -----------------------------

chmod 600 "${APP_WORKDIR:-/var/www}/env.txt"
