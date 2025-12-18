# PHP 8.2 requis par composer.lock
FROM php:8.2-cli

# Dépendances système
RUN apt-get update && apt-get install -y \
    git \
    unzip \
    libzip-dev \
    libsqlite3-dev \
    sqlite3 \
    && docker-php-ext-install \
    zip \
    pdo \
    pdo_sqlite \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Installer Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# Dossier de travail
WORKDIR /var/www/html

# Cloner le projet
RUN git clone https://gitlab.com/docusland-courses/php/sample-laravel .

# Fix sécurité Git
RUN git config --global --add safe.directory /var/www/html

# Installer les dépendances
RUN composer install

# Base de données SQLite
RUN mkdir -p database \
    && touch database/database.sqlite

# Configuration Laravel
RUN cp .env.example .env \
    && sed -i 's/DB_CONNECTION=.*/DB_CONNECTION=sqlite/' .env \
    && sed -i 's|DB_DATABASE=.*|DB_DATABASE=/var/www/html/database/database.sqlite|' .env

# Clé Laravel
RUN php artisan key:generate

EXPOSE 8000

CMD ["php", "artisan", "serve", "--host=0.0.0.0", "--port=8000"]