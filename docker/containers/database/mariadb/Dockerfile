# ========================================================================
# MariaDB 11.3 Dockerfile
# ========================================================================
    
# -- Use the official MariaDB image as a base
# -- https://hub.docker.com/_/mariadb
FROM mariadb:11.3

# -- Healthcheck to monitor database status
# -- This checks if the MariaDB server is running and healthy
HEALTHCHECK --interval=10s --timeout=5s --start-period=10s --retries=5 \
  CMD mariadb-admin ping -uroot -p"$MYSQL_ROOT_PASSWORD" --silent || exit 1


# HEALTHCHECK --interval=10s --timeout=5s --retries=5 \
#   CMD mysqladmin ping -h localhost || exit 1

# HEALTHCHECK --interval=10s --timeout=5s --retries=5 \
#   CMD mysqladmin ping -h 127.0.0.1 || exit 1

# HEALTHCHECK --interval=10s --timeout=5s --retries=5 \
#   CMD mysqladmin ping || exit 1