Gutendex – Dockerized Book Search API
============================================
Gutendex is a simple, self-hosted Web API for serving book catalog information from
Project Gutenberg, an online library of free public-domain ebooks.

This project is a fully Dockerized, production-like deployment of the Gutendex system, built as part of a DevOps & Containerization exam.

🚀 Why This Project?
Project Gutenberg is an extremely valuable source of literature, but its large scale makes it
difficult to analyze and access programmatically.
Gutendex solves this by exposing the catalog through a clean and simple REST API.

This project demonstrates how to take an existing open-source system and deploy it in a stable, scalable, containerized environment.

🧠 How It Works
============================================
Gutendex uses Django to download catalog data and serve it through a JSON REST API.

Project Gutenberg does not provide a public API. Instead, it publishes large nightly XML archive files.
Gutendex automatically:

Downloads these XML files

Parses and extracts catalog data

Stores the parsed data in a PostgreSQL database

Exposes the data through a clean REST API

🏗️ System Architecture (Dockerized)

The entire system is orchestrated using Docker Compose and includes:

Django – Backend service and API layer

PostgreSQL – Persistent relational database

Nginx – Reverse proxy and static file server

⚙️ Key DevOps Features
============================================
✅ Full Docker Compose orchestration
✅ Persistent volumes for database and static files
✅ Healthchecks for all core services
✅ Automatic migrations & collectstatic on startup
✅ Nginx serves static files and proxies requests to Django
✅ End-to-end verification using curl and browser testing
✅ Real-time access to Project Gutenberg catalog data

