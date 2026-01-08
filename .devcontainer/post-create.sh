#!/bin/bash
set -e

echo "Installing Composer dependencies..."
composer install

echo "Installing npm dependencies..."
npm install

echo "Setting up environment file..."
if [ ! -f .env ]; then
    cp .env.example .env
    php artisan key:generate
fi

echo "Creating SQLite database if it doesn't exist..."
touch database/database.sqlite

echo "Running migrations..."
php artisan migrate --force

echo "DevContainer setup complete!"
echo ""
echo "Available commands:"
echo "  composer dev     - Start development servers (Laravel + Queue + Vite)"
echo "  composer test    - Run tests"
echo "  php artisan ...  - Run artisan commands"
