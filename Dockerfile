# Simple static deployment using Nginx on Railway
FROM nginx:alpine

# Remove default config and add ours
RUN rm -f /etc/nginx/conf.d/default.conf
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Copy static files
COPY index.html /usr/share/nginx/html/index.html

# Static assets directory (optional placeholder)
# COPY assets/ /usr/share/nginx/html/assets/

EXPOSE 80

# Healthcheck (optional)
HEALTHCHECK --interval=30s --timeout=3s --start-period=10s --retries=3 CMD wget -qO- http://localhost/ || exit 1
