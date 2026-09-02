# ========================================================================
# Node.js Dockerfile
# ========================================================================

# -- Use the official Node.js image as a base
# -- https://hub.docker.com/_/node
# Use `node:20-bullseye` for Max OS compatibility
# FROM node:20-bullseye
FROM node:24
# FROM --platform=linux/amd64 node:20

# -- Install system dependencies
# -- Required for PHP extensions and common tools
# -- Clean up apt cache to reduce image size
RUN apt-get update && apt-get install -y bash

# -- Set working directory
# -- Default: /var/www
WORKDIR ${APP_WORKDIR:-/var/www}

# -- Keep the container running
# -- This is useful for development purposes
# -- In production, you would run your Node.js application here 
CMD ["tail", "-f", "/dev/null"]
