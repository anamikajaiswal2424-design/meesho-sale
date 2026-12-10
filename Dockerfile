FROM php:8.2-apache

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        libfreetype6-dev \
        libjpeg62-turbo-dev \
        libonig-dev \
        libpng-dev \
        libwebp-dev \
    && docker-php-ext-configure gd --with-freetype --with-jpeg --with-webp \
    && docker-php-ext-install -j"$(nproc)" gd mbstring mysqli \
    && a2enmod rewrite \
    && printf '%s\n' \
        '<Directory /var/www/html>' \
        '    Options FollowSymLinks' \
        '    AllowOverride All' \
        '    Require all granted' \
        '</Directory>' \
        > /etc/apache2/conf-available/codeigniter.conf \
    && printf '%s\n' 'Listen ${PORT}' > /etc/apache2/ports.conf \
    && sed -i 's/<VirtualHost \*:80>/<VirtualHost *:${PORT}>/' /etc/apache2/sites-available/000-default.conf \
    && a2enconf codeigniter \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /var/www/html
COPY . /var/www/html
COPY docker-entrypoint.sh /usr/local/bin/codeigniter-entrypoint

RUN chmod +x /usr/local/bin/codeigniter-entrypoint \
    && rm -rf application/cache application/logs upload \
    && ln -s /tmp/ci-cache application/cache \
    && ln -s /tmp/ci-logs application/logs \
    && ln -s /tmp/ci-uploads upload

ENV CI_ENV=production \
    CI_SESSION_SAVE_PATH=/tmp/ci-sessions \
    PORT=80

EXPOSE 80
ENTRYPOINT ["/usr/local/bin/codeigniter-entrypoint"]
