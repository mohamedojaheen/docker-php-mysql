# Docker PHP and MySQL

**A two-container web app: a PHP page that reads records from MySQL, started with one command.**

[![Build](https://github.com/mohamedojaheen/docker-php-mysql/actions/workflows/ci.yml/badge.svg)](https://github.com/mohamedojaheen/docker-php-mysql/actions/workflows/ci.yml) ![Docker](https://img.shields.io/badge/Docker-2496ED?logo=docker&logoColor=white) ![PHP](https://img.shields.io/badge/PHP-777BB4?logo=php&logoColor=white) ![MySQL](https://img.shields.io/badge/MySQL-4479A1?logo=mysql&logoColor=white)

```mermaid
flowchart LR
    A[Browser] -->|port 80| B[web<br/>PHP and Apache]
    B -->|SQL| C[(db<br/>MySQL)]
    D[init.sql] --> C
```

## Run it

```bash
git clone https://github.com/mohamedojaheen/docker-php-mysql.git
cd docker-php-mysql
docker compose up --build
```

Open <http://localhost>. MySQL can take a few seconds on first start, so refresh if the page shows a connection error.

The records are made-up sample data. The database uses an empty root password and publishes port 3306: fine on your own machine, never on a shared one.
