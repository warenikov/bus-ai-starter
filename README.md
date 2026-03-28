# БУС AI Starter

Стартер-кит для разработки сайтов на **1C-Битрикс Управление Сайтом (БУС)** с поддержкой AI-агентов.

## Что включено

- **Скелет проекта** — структура `local/` для кастомного кода
- **Docker-окружение** — nginx + php-fpm + mysql для локальной разработки
- **AI-инструкции** — папка `instructions/` с детальными знаниями по D7 API и старому ядру
- **Claude Skills** — `.claude/skills/` для работы с Claude Code

## Быстрый старт

```bash
cp .env.example .env
# Отредактировать .env под свои нужды
make dev
```

## Структура

```
├── .claude/skills/      — AI-скиллы для Claude Code
├── instructions/        — База знаний для AI-агентов
├── local/               — Кастомный код сайта
│   ├── components/
│   ├── modules/
│   ├── templates/
│   └── php_interface/
├── docker/              — Docker-конфигурации
├── docker-compose.yml
├── makefile
└── CLAUDE.md            — Инструкции для AI
```

## Команды

| Команда | Описание |
|---------|----------|
| `make dev` | Запустить окружение |
| `make down` | Остановить |
| `make logs` | Логи контейнеров |
| `make shell` | Shell в php-fpm |
| `make mysql` | MySQL консоль |
