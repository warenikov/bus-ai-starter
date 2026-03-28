ARG PHP_VERSION=8.2
FROM php:${PHP_VERSION}-fpm-alpine

# Extensions required by 1C-Bitrix
RUN apk add --no-cache \
    freetype-dev \
    libjpeg-turbo-dev \
    libpng-dev \
    libzip-dev \
    icu-dev \
    oniguruma-dev \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install \
        gd \
        pdo_mysql \
        mysqli \
        mbstring \
        zip \
        intl \
        opcache \
        exif \
        pcntl \
        bcmath

# Recommended php.ini settings for Bitrix
RUN echo "upload_max_filesize=100M" > /usr/local/etc/php/conf.d/bitrix.ini \
    && echo "post_max_size=100M" >> /usr/local/etc/php/conf.d/bitrix.ini \
    && echo "max_execution_time=300" >> /usr/local/etc/php/conf.d/bitrix.ini \
    && echo "memory_limit=256M" >> /usr/local/etc/php/conf.d/bitrix.ini \
    && echo "date.timezone=Europe/Moscow" >> /usr/local/etc/php/conf.d/bitrix.ini

WORKDIR /var/www/html
