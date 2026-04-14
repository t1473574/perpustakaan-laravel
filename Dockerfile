FROM php:8.2-cli

# install dependency linux
RUN apt-get update && apt-get install -y \
    git unzip libpq-dev libzip-dev zip curl

# install extension php
RUN docker-php-ext-install pdo pdo_mysql pdo_pgsql zip

# install composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

WORKDIR /app

COPY . .

RUN composer install --no-dev --optimize-autoloader

EXPOSE 10000

CMD php artisan serve --host=0.0.0.0 --port=10000