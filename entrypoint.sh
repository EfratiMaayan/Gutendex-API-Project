#!/bin/sh

# If there is an error – stop immediately
set -e  

# Default for the DB name and port, if not defined in ENV - for testing the DB
: "${DATABASE_HOST:=db}"
: "${DATABASE_PORT:=5432}"

# Defaults for server bind
: "${BIND_HOST:=0.0.0.0}"
: "${BIND_PORT:=8000}"

echo "Waiting for PostgreSQL at ${DATABASE_HOST}:${DATABASE_PORT}..."

#  Loop – waiting for the DB to load before building it
until nc -z "${DATABASE_HOST}" "${DATABASE_PORT}"; do
  echo "PostgreSQL is unavailable - sleeping"
  sleep 2
done

echo "PostgreSQL is up - continuing..."

echo "Running Django migrations..."
python manage.py migrate --noinput # Running migrations to DB

echo "Running updatecatalog (this may take a while)..."
python manage.py updatecatalog

echo "Collecting static files..."
python manage.py collectstatic --noinput

echo "Starting Django server at ${BIND_HOST}:${BIND_PORT} ..."
exec python manage.py runserver "${BIND_HOST}:${BIND_PORT}"

