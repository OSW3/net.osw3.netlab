# ========================================================================
# Dockerfile for PHP-FPM 8.4
# ========================================================================

# -- Use the official PHP image as a base
# -- https://hub.docker.com/_/php
FROM php:8.4-fpm


# ------------------------------------------------------------------------
# SYSTEM DEPENDENCIES
# ------------------------------------------------------------------------

# -- Install system dependencies
# -- Required for PHP extensions and common tools
# -- Clean up apt cache to reduce image size
RUN apt-get update && apt-get install -y \
    bash \
    libfreetype6-dev \
    libjpeg62-turbo-dev \
    libpng-dev \
    libzip-dev \
    zip unzip \
    git curl \
    libonig-dev \
    libxml2-dev \
    tzdata \
    && rm -rf /var/lib/apt/lists/*

# -- GD configuration
# -- Configure GD extension with JPEG and FreeType support
RUN docker-php-ext-configure gd \
    --with-freetype \
    --with-jpeg

# -- PHP Extensions
# -- Install commonly used PHP extensions for web applications
# -- Adjust the list as per your application's requirements
RUN docker-php-ext-install -j$(nproc) \
    gd \
    mbstring \
    pdo \
    pdo_mysql \
    zip \
    exif \
    opcache



# ------------------------------------------------------------------------
# COMPOSER & PHP DEPENDENCIES
# ------------------------------------------------------------------------

# -----------------------------
# Install Composer
# -----------------------------

# -- Copy Composer from the official Composer image
# -- This ensures we have the latest stable version of Composer
# -- More info: https://hub.docker.com/_/composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# -- Alternatively, install Composer manually
# -- Uncomment the lines below if you prefer manual installation
# -- Note: The official Composer image is recommended for simplicity and reliability
# RUN apt-get update && apt-get install -y curl zip unzip git && rm -rf /var/lib/apt/lists/*
# RUN php -r "copy('https://getcomposer.org/installer', 'composer-setup.php');" \
#  && php composer-setup.php --install-dir=/usr/bin --filename=composer \
#  && php -r "unlink('composer-setup.php');"



# ------------------------------------------------------------------------
# WORKDIR & PROJECT
# ------------------------------------------------------------------------

# -- Expose PHP-FPM port
# -- Default is 9000
EXPOSE ${SERVER_PORT:-9000}

# -- Set working directory
# -- Default: /var/www
WORKDIR ${APP_WORKDIR:-/var/www}


# ------------------------------------------------------------------------
# RUNTIME
# ------------------------------------------------------------------------

# -- Entrypoint
# -- Copy entrypoint script and set permissions
COPY docker/scripts/entrypoint.sh /usr/local/bin/entrypoint.sh
COPY docker/containers/server/php/scripts /opt/scripts
# COPY docker/containers/server/php/config /opt/php
RUN chmod +x /usr/local/bin/entrypoint.sh
RUN chmod +x /opt/scripts/*.sh || true
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]

# -- Command to run PHP-FPM
# -- This starts the PHP FastCGI Process Manager
CMD ["php-fpm"]


# ------------------------------------------------------------------------
# PERMISSIONS & OWNERSHIP
# ------------------------------------------------------------------------

# -- Switch to www-data user for better security
# -- This user has limited permissions
USER www-data


# ------------------------------------------------------------------------
# HEALTHCHECK
# ------------------------------------------------------------------------

# -- Healthcheck to monitor PHP-FPM status
# -- This checks if PHP-FPM is running and healthy
HEALTHCHECK --interval=30s --timeout=5s --retries=3 \
  CMD php-fpm -t || exit 1