# Центральный узел знаний: Разработка сайтов на 1C-Битрикс (БУС)

## Назначение

Этот файл — **точка входа** для AI-агентов, работающих с проектами на 1C-Битрикс Управление Сайтом. Содержит только общую информацию и ссылки на специализированные разделы.

## Архитектура базы знаний

```
instructions/
├── knowledge.md              ← ты здесь (центральный узел)
├── bitrix/
│   ├── knowledge.md          — обзор платформы, D7 vs старое ядро
│   ├── old-kernel.md         — C-классы: CIBlock, CUser, CModule и др.
│   ├── d7-api.md             — D7 API: \Bitrix\Main\*, Application, Context
│   ├── components.md         — компоненты: кастомные и шаблоны стандартных
│   ├── modules.md            — разработка кастомных модулей
│   ├── orm.md                — ORM: DataManager, Query, Entity
│   └── events.md             — система событий: регистрация и обработка
└── php/
    ├── knowledge.md          — PHP-практики для Битрикс-проектов
    └── code-review.md        — чеклист code review
```

---

## Общая архитектура БУС-проекта

### Где лежит код

| Папка | Назначение |
|-------|-----------|
| `bitrix/` | Ядро Битрикс — **не трогать** |
| `local/components/` | Кастомные компоненты |
| `local/modules/` | Кастомные модули |
| `local/templates/` | Шаблоны сайта |
| `local/php_interface/init.php` | Обработчики событий, хуки |
| `upload/` | Загруженные файлы |
| `bitrix/components/bitrix/` | Стандартные компоненты (не менять напрямую) |

### Переопределение стандартных компонентов

Шаблоны стандартных компонентов переопределяются в:
- `local/components/bitrix/<component.name>/templates/<template.name>/` — переопределение шаблона конкретного компонента
- `local/templates/<site.template>/components/bitrix/<component.name>/` — переопределение в рамках шаблона сайта

---

## Ключевые принципы

1. **D7 везде, где возможно** — старое ядро только если нет D7-аналога
2. **Только `local/`** — никаких правок в `bitrix/`
3. **ORM вместо SQL** — использовать `\Bitrix\Main\ORM\Query\Query`
4. **`Loader::includeModule()`** перед использованием любого модуля
5. **Кэширование** — использовать стандартные механизмы Битрикс

---

## Быстрая навигация по задачам

| Задача | Раздел |
|--------|--------|
| Работа с инфоблоками | `bitrix/old-kernel.md` → CIBlock, CIBlockElement |
| Работа с пользователями | `bitrix/old-kernel.md` → CUser |
| D7 запросы к БД | `bitrix/orm.md` |
| Создать компонент | `bitrix/components.md` |
| Поправить шаблон стандартного компонента | `bitrix/components.md` → Переопределение |
| Создать модуль | `bitrix/modules.md` |
| Подписаться на событие | `bitrix/events.md` |
| Application / Context / Request | `bitrix/d7-api.md` |
