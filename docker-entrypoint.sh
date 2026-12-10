#!/bin/sh
set -eu

. /etc/apache2/envvars

: "${DB_HOST:?Set DB_HOST in Vercel project environment variables}"
: "${DB_NAME:?Set DB_NAME in Vercel project environment variables}"
: "${DB_USER:?Set DB_USER in Vercel project environment variables}"
: "${DB_PASSWORD:?Set DB_PASSWORD in Vercel project environment variables}"
: "${APP_ENCRYPTION_KEY:?Set APP_ENCRYPTION_KEY in Vercel project environment variables}"

export APACHE_RUN_DIR=/tmp/apache2/run
export APACHE_PID_FILE=/tmp/apache2/run/apache2.pid
export APACHE_LOCK_DIR=/tmp/apache2/lock
export APACHE_LOG_DIR=/tmp/apache2/log

mkdir -p "$APACHE_RUN_DIR" "$APACHE_LOCK_DIR" "$APACHE_LOG_DIR" \
    /tmp/ci-cache /tmp/ci-logs /tmp/ci-sessions /tmp/ci-uploads
touch /tmp/ci-cache/index.html /tmp/ci-logs/index.html /tmp/ci-uploads/index.html
chown -R www-data:www-data /tmp/apache2 /tmp/ci-cache /tmp/ci-logs /tmp/ci-sessions /tmp/ci-uploads

exec apache2 -DFOREGROUND
