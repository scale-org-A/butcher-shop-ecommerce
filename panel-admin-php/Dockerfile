FROM php:8.2-apache

# Extensión necesaria para conectar con MySQL/MariaDB
RUN docker-php-ext-install mysqli

# Copiamos el código de la aplicación al docroot de Apache
COPY . /var/www/html/

EXPOSE 80
