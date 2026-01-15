FROM dunglas/frankenphp

# System deps
RUN apt-get update && apt-get install -y unzip && rm -rf /var/lib/apt/lists/*

# Extensions
RUN install-php-extensions pdo_pgsql intl

# Install Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# Symfony en mode prod
ENV APP_ENV=prod

# Copy codebase
COPY . /app

# Install deps (APP_ENV=prod so no dev bundles)
RUN composer install --no-dev --optimize-autoloader --no-scripts \
    && composer dump-autoload --optimize \
    && php bin/console importmap:install \
    && php bin/console asset-map:compile

# entrypoint script
COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

ENTRYPOINT ["docker-entrypoint.sh"]

