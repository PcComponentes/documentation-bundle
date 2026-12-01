FROM php:8.4-fpm-alpine3.23 AS php8

ADD https://github.com/mlocati/docker-php-extension-installer/releases/latest/download/install-php-extensions /usr/local/bin
RUN apk update \
    && chmod +x /usr/local/bin/install-php-extensions \
    && /usr/local/bin/install-php-extensions zip-stable xdebug-stable

COPY --from=composer/composer:2-bin /composer /usr/bin/composer

ENV PATH=/var/app/bin:/var/app/vendor/bin:$PATH

WORKDIR /var/app

FROM php:7.4.29-cli-alpine3.15 AS php7

ADD https://github.com/mlocati/docker-php-extension-installer/releases/latest/download/install-php-extensions /usr/local/bin
RUN apk update \
    && chmod +x /usr/local/bin/install-php-extensions \
    && /usr/local/bin/install-php-extensions zip-stable xdebug-3.1.6 \
    && curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/bin/ --filename=composer

ENV PATH /var/app/bin:/var/app/vendor/bin:$PATH

WORKDIR /var/app
