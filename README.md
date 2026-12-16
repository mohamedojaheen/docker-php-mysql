# Docker PHP and MySQL

**A two-container web app, database included, that starts with one command and is build-tested on every push.**

[![Build](https://github.com/mohamedojaheen/docker-php-mysql/actions/workflows/ci.yml/badge.svg)](https://github.com/mohamedojaheen/docker-php-mysql/actions/workflows/ci.yml) ![Docker](https://img.shields.io/badge/Docker-2496ED?logo=docker&logoColor=white) ![PHP 8.3](https://img.shields.io/badge/PHP%208.3-777BB4?logo=php&logoColor=white) ![Apache](https://img.shields.io/badge/Apache-D22128?logo=apache&logoColor=white) ![MySQL](https://img.shields.io/badge/MySQL-4479A1?logo=mysql&logoColor=white)

## Architecture

```mermaid
flowchart LR
    U[Browser] -- :80 --> W[web container<br/>PHP and Apache]
    W -- SQL over the Compose network --> D[(db container<br/>MySQL :3306)]
    S[init.sql] -- first start --> D
```

1. The page loads and calls `fetch_data.php`.
2. PHP connects to the host `db`, the service name Compose resolves.
3. The `student` table is returned as an HTML table.

## Files

| File | Role |
|---|---|
| `docker-compose.yml` | The two services and their ports |
| `html/dockerfile` | PHP 8.3 with `mysqli` and `pdo_mysql` |
| `html/index.html`, `html/fetch_data.php` | Front and back end |
| `mysql/dockerfile`, `mysql/init.sql` | Database image, schema and sample rows |

## Run it

```bash
git clone https://github.com/mohamedojaheen/docker-php-mysql.git
cd docker-php-mysql
docker compose up --build
```

Open <http://localhost>. Stop with `docker compose down`.

## Troubleshooting

| Symptom | Cause |
|---|---|
| Connection error on first load | MySQL is still starting; refresh |
| Port already in use | Change `80:80` or `3306:3306` in the Compose file |
| Data did not change after editing `init.sql` | Run `docker compose down -v` to recreate the volume |

## Automated check

GitHub Actions builds both images, starts them and waits until the page returns real database rows.

## Before using it elsewhere

Records are made up. The database has an empty root password and publishes its port, which is fine on your own machine only. Use secrets, a restricted user, a health check and a pinned MySQL version anywhere else.
