# Carnicería Els Quitos — Full-Stack E-Commerce Platform

Two full-stack web applications built as part of a Web Application Development (DAW) program, simulating the customer-facing online store and the internal back-office admin panel of a real butcher shop. Both applications operate on the same relational database, demonstrating two independent full-stack implementations (Java and PHP) sharing a single data layer.

[![Java](https://img.shields.io/badge/Java-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)](#)
[![PHP](https://img.shields.io/badge/PHP-777BB4?style=for-the-badge&logo=php&logoColor=white)](#)
[![MariaDB](https://img.shields.io/badge/MariaDB-003545?style=for-the-badge&logo=mariadb&logoColor=white)](#)
[![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](#)
[![Apache Maven](https://img.shields.io/badge/Apache%20Maven-C71A36?style=for-the-badge&logo=apachemaven&logoColor=white)](#)
[![Apache Tomcat](https://img.shields.io/badge/Apache%20Tomcat-F8DC75?style=for-the-badge&logo=apachetomcat&logoColor=black)](#)
[![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)](#)
[![Bootstrap](https://img.shields.io/badge/Bootstrap-7952B3?style=for-the-badge&logo=bootstrap&logoColor=white)](#)
[![HTML5](https://img.shields.io/badge/HTML5-E34F26?style=for-the-badge&logo=html5&logoColor=white)](#)
[![CSS3](https://img.shields.io/badge/CSS3-1572B6?style=for-the-badge&logo=css3&logoColor=white)](#)
[![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?style=for-the-badge&logo=javascript&logoColor=black)](#)

## Overview

This repository contains two independent, dockerized web applications backed by a shared MariaDB schema:

| Project                                       | Description                                                                                                 | Stack                                                        |
| --------------------------------------------- | ----------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------ |
| [`tienda-online-java/`](./tienda-online-java) | Customer-facing storefront: product catalog, registration/login, shopping cart, checkout and order tracking | Java (Servlets + JSP), Jakarta EE, Maven, MariaDB            |
| [`panel-admin-php/`](./panel-admin-php)       | Internal back-office admin panel: user, product and order management                                        | PHP, MySQL/MariaDB, lightweight MVC (control / model / view) |

## Skills demonstrated

- **Backend development** in two different stacks: Java Servlets/JSP (Jakarta EE) and PHP, each with its own data-access layer.
- **Relational database design**: normalized schema with foreign keys across `usuarios`, `productos`, `pedidos` and `detalle` tables (see [`database/schema.sql`](./database/schema.sql)).
- **Secure data access**: all SQL queries use prepared statements / parameterized queries to prevent SQL injection.
- **Configuration management**: database credentials are read from environment variables instead of being hardcoded in source (see `.env.example`), following the twelve-factor app principle of externalized config.
- **Containerization & orchestration**: each application has its own `Dockerfile`, and a root `docker-compose.yml` orchestrates both apps alongside a shared MariaDB instance with automatic schema seeding.
- **Build tooling**: Maven-based build and packaging for the Java application.
- **Responsive front-end**: Bootstrap-based UI across both applications.

## Architecture

```mermaid
flowchart LR
    subgraph Clients
        A[Customer] -->|HTTP :8080| B["tienda-online-java<br/>(Java Servlets / JSP)"]
        C[Store Admin] -->|HTTP :8000| D["panel-admin-php<br/>(PHP)"]
    end
    B --> E[("MariaDB<br/>bdweb")]
    D --> E
```

## Repository structure

```
web_carniceria/
├── tienda-online-java/     Customer storefront (Java / JSP)
├── panel-admin-php/        Admin back office (PHP)
├── database/
│   └── schema.sql          Schema + sample data (MariaDB/MySQL)
├── docker-compose.yml      Orchestrates both apps + shared database
├── .env.example            Sample environment variables
└── README.md
```

## Getting started (recommended: Docker)

Requirements: [Docker](https://www.docker.com/) and Docker Compose.

```bash
cp .env.example .env
docker compose up --build
```

This spins up 3 containers:

- **db** — MariaDB, automatically seeded with the schema in `database/schema.sql` on first startup.
- **panel-admin-php** — available at http://localhost:8000
- **tienda-online-java** — available at http://localhost:8080/tienda

> Database credentials are no longer hardcoded in the source code — they are read from environment variables (see `.env.example`). Manual installation steps (without Docker) are documented in each sub-project's README.

**Demo login (admin panel):** the seeded database includes a sample admin account — user `admin`, password `admin123`. All seed data is fictitious.

## Project documentation

- [Customer storefront (Java) — README](./tienda-online-java/README.md)
- [Admin back office (PHP) — README](./panel-admin-php/README.md)

## Author

Nuria Sanchis — [nurisanpi@gmail.com](mailto:nurisanpi@gmail.com)
