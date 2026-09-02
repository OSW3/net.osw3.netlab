#!/bin/bash
## ========================================================================
## Generate .env File Script
## ========================================================================

## Set strict mode
set -euo pipefail


## -----------------------------
## Generate .env File
## -----------------------------

cat > "${APP_WORKDIR:-/var/www}/.env" << EOF
## ========================================================================
## ${APP_NAME} - ${APP_ENV} Environment Configuration
## Generated at $(date -u +"%Y-%m-%d %H:%M:%S UTC")
## ========================================================================

## =============================
## Application settings.
## =============================

# The application environment (e.g., dev, prod).
APP_ENV="${APP_ENV:-dev}"

# The application debug mode (true or false).
APP_DEBUG=${APP_DEBUG:-false}

# The application secret key used for cryptographic operations.
APP_SECRET=${APP_SECRET:-change-me}

# The shared directory for the application. This is used for storing files that need to be accessible across different environments or instances of the application.
APP_SHARE_DIR=${APP_SHARE_DIR:-var/share}



## =============================
## Proxy settings.
## =============================

# The trusted proxies for the application. This is used to determine which proxies are trusted to forward client information.
TRUSTED_PROXIES=${TRUSTED_PROXIES:-null}



## =============================
## Database configuration
## =============================

# The database table prefix (e.g., dev_, abc123_).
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
MAILER_NAME="${MAILER_NAME:-}"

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

chmod 600 "${APP_WORKDIR:-/var/www}/.env"
chown www-data:www-data "${APP_WORKDIR:-/var/www}/.env"
