---
name: manage-bus-environment
description: Manage the 1C-Bitrix local development environment using Docker and Makefile. Use when starting/stopping services, checking logs, or managing the database.
---

# Manage БУС Environment

## Quick Commands

```bash
make dev        # Start environment (nginx + php-fpm + mysql)
make dev-d      # Start in background
make down       # Stop containers
make logs       # View all logs
make shell      # SSH into php-fpm container
make mysql      # MySQL console
make build      # Rebuild images (after Dockerfile change)
make clean      # Remove containers + volumes (destructive!)
```

## Initial Setup

```bash
# 1. Copy env file
cp .env.example .env

# 2. Edit .env (set passwords, etc.)

# 3. Start
make dev
```

## Environment Variables (.env)

| Variable | Description | Default |
|----------|-------------|---------|
| `MYSQL_ROOT_PASSWORD` | MySQL root password | `rootpass` |
| `MYSQL_DATABASE` | Database name | `bitrix` |
| `MYSQL_USER` | DB user | `bitrix` |
| `MYSQL_PASSWORD` | DB password | `bitrixpass` |
| `PHP_VERSION` | PHP version | `8.2` |
| `NGINX_PORT` | HTTP port | `80` |
| `SITE_HOST` | Local domain | `localhost` |

## Services

| Service | Container | Port |
|---------|-----------|------|
| nginx | nginx | 80 |
| php-fpm | php-fpm | 9000 (internal) |
| mysql | mysql | 3306 |

## Troubleshooting

**Bitrix installer can't connect to MySQL:**
- Host: `mysql` (not `localhost` — Docker network)
- Port: `3306`
- User/Pass: from `.env`

**Permission issues on files:**
```bash
make shell
chown -R www-data:www-data /var/www/html/upload
chmod -R 775 /var/www/html/upload
```

**Rebuild PHP image (after adding extensions):**
```bash
make build
```

**View MySQL logs:**
```bash
docker-compose logs mysql
```
