.PHONY: help dev down logs shell mysql build

DOCKER_COMPOSE = docker-compose

help:
	@echo "БУС AI Starter — команды"
	@echo "========================"
	@echo ""
	@echo "  dev     Запустить окружение (nginx + php-fpm + mysql)"
	@echo "  down    Остановить контейнеры"
	@echo "  logs    Логи всех контейнеров"
	@echo "  shell   Shell в php-fpm контейнер"
	@echo "  mysql   MySQL консоль"
	@echo "  build   Пересобрать образы"
	@echo "  clean   Удалить контейнеры и volumes"
	@echo ""
	@echo "Быстрый старт: make dev"

.DEFAULT_GOAL := help

dev:
	@echo "Запускаем окружение..."
	$(DOCKER_COMPOSE) --env-file .env up --build

dev-d:
	@echo "Запускаем окружение в фоне..."
	$(DOCKER_COMPOSE) --env-file .env up --build -d

down:
	$(DOCKER_COMPOSE) down --remove-orphans

logs:
	$(DOCKER_COMPOSE) logs -f

shell:
	$(DOCKER_COMPOSE) exec php-fpm sh

mysql:
	$(DOCKER_COMPOSE) exec mysql mysql -u${MYSQL_USER:-bitrix} -p${MYSQL_PASSWORD:-bitrixpass} ${MYSQL_DATABASE:-bitrix}

build:
	$(DOCKER_COMPOSE) build --no-cache

clean:
	$(DOCKER_COMPOSE) down --remove-orphans --volumes
