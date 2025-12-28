#!/bin/sh
set -e

# Run migrations automatically
echo "Running migrations..."
php artisan migrate --force

# Start FrankenPHP (the main process)
echo "Starting FrankenPHP..."
exec frankenphp run --config /etc/caddy/Caddyfile