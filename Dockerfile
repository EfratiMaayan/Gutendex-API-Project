# Using Python compatible with Django 1.11
FROM python:3.7-slim

# Best practices for Python in Docker
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Working directory inside the container
WORKDIR /app

# Install system libraries needed for psycopg2 + nc for DB checks
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        build-essential \
        libpq-dev \
        netcat-openbsd \
        curl && \
    rm -rf /var/lib/apt/lists/*

# Install Python dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy project files (minimal but enough for Django to run)
COPY manage.py .
COPY books ./books
COPY gutendex ./gutendex
COPY catalog_files ./catalog_files
COPY license .
#COPY static ./static
COPY .env /app/

# ENTRYPOINT script
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

RUN mkdir -p /app/static

# Django port
EXPOSE 8000

# Entry point
ENTRYPOINT ["/entrypoint.sh"]

