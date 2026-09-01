# ========================================================================
# Nginx Dockerfile
# ========================================================================

# -- Use the official Nginx image as a base
# -- https://hub.docker.com/_/nginx
FROM nginx:alpine

# -- Install system dependencies
# -- Required for gettext tool and curl for health checks
RUN apk add --no-cache gettext curl

# -- Expose Nginx port
# -- Default is 80
EXPOSE ${PROXY_PORT:-80}

# -- Set working directory
# -- Default: /var/www
WORKDIR ${APP_WORKDIR:-/var/www}

# -- Command to run Nginx
# -- This starts the Nginx web server
CMD ["nginx", "-g", "daemon off;"]

# -- Healthcheck to monitor Nginx status
# -- This checks if the Nginx web server is running and healthy
HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
  CMD wget --no-verbose --tries=1 --spider http://127.0.0.1/.well-known/health || exit 1
