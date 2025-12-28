FROM dunglas/frankenphp:1.3-php8.4

# 1. Install system dependencies & PHP extensions
RUN install-php-extensions pdo_mysql gd zip intl bcmath opcache

# 2. Get Composer from the official image
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

WORKDIR /app

# 3. Copy everything
COPY . .

# 4. Install dependencies (now composer will be found)
RUN composer install --no-dev --optimize-autoloader --no-scripts

# Clear any local caches that might have been copied over
RUN php artisan config:clear && \
    php artisan route:clear && \
    php artisan view:clear

# 5. Set permissions
RUN chmod +x docker-entrypoint.sh \
    && mkdir -p storage/framework/sessions storage/framework/views storage/framework/cache bootstrap/cache \
    && chown -R www-data:www-data /app \
    && chmod -R 775 storage bootstrap/cache

ENV SERVER_NAME=":80"
ENV APP_RUNTIME="Laravel\Octane\FrankenPhp\Runtime"

EXPOSE 80

ENTRYPOINT ["./docker-entrypoint.sh"]