---
name: manage-bus-environment
description: Manage the 1C-Bitrix local development environment using Docker and Makefile. Use when starting/stopping services, viewing logs, or accessing containers.
---

# Manage БУС Environment

## Commands

```bash
make dev        # Start: nginx + php-fpm + mysql
make dev-d      # Start in background
make down       # Stop containers
make logs       # Stream all logs
make shell      # Shell into php-fpm
make mysql      # MySQL console
make build      # Rebuild images (after Dockerfile changes)
make clean      # Remove containers + volumes (destructive)
```

## Initial setup

```bash
cp .env.example .env
# Edit .env if needed
make dev
```

## Services

| Service | Container | Port |
|---------|-----------|------|
| nginx | nginx | 80 |
| php-fpm | php-fpm | 9000 (internal) |
| mysql | mysql | 3306 |

## Bitrix installer DB connection

When running Bitrix installer, use these DB settings:
- **Host**: `mysql` (not `localhost`)
- **Port**: `3306`
- **DB / User / Pass**: values from `.env`

## Common issues

**File permission errors:**
```bash
make shell
chown -R www-data:www-data /var/www/html/upload
chmod -R 775 /var/www/html/upload
```

**PHP extension missing:** edit `docker/php/Dockerfile`, then `make build`.

**View MySQL logs:** `docker-compose logs mysql`
