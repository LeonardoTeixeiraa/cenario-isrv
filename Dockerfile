FROM php:8.2-apache

WORKDIR /var/www/html

RUN apt-get update && apt-get install -y \
    libpq-dev \
    default-mysql-client 

RUN docker-php-ext-install pdo pdo_pgsql pdo_mysql

COPY ./src .

EXPOSE 80