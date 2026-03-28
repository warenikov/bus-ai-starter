---
name: navigate-bus-project
description: Understand the 1C-Bitrix (БУС) project structure. Use this skill to find where specific code (components, modules, templates, hooks) is located.
---

# Navigate БУС Project

## Project Structure

```text
project/
├── bitrix/                   # Bitrix core — DO NOT MODIFY
├── local/                    # All custom code lives here
│   ├── components/           # Custom components
│   │   └── <vendor>/
│   │       └── <component.name>/
│   │           ├── component.php
│   │           ├── .parameters.php
│   │           ├── .description.php
│   │           └── templates/
│   │               └── .default/
│   │                   └── template.php
│   ├── modules/              # Custom modules
│   │   └── <vendor>.<module>/
│   │       ├── install/
│   │       │   └── index.php
│   │       ├── lib/          # D7 classes
│   │       ├── include.php
│   │       └── options.php
│   ├── templates/            # Site templates
│   │   └── <template.name>/
│   │       ├── header.php
│   │       ├── footer.php
│   │       ├── .left.php
│   │       ├── .right.php
│   │       ├── components/   # Component template overrides for this site template
│   │       └── page_templates/
│   └── php_interface/
│       └── init.php          # Event handlers, hooks — runs on every request
├── upload/                   # Uploaded files — usually in .gitignore
├── docker/                   # Docker configuration
├── docker-compose.yml
├── makefile
├── CLAUDE.md
└── instructions/             # AI knowledge base
```

## Key Locations by Task

| Task | Location |
|------|----------|
| **Create custom component** | `local/components/<vendor>/<name>/` |
| **Override standard component template** | `local/components/bitrix/<name>/templates/<tpl>/` |
| **Override component in site template** | `local/templates/<tpl>/components/bitrix/<name>/` |
| **Create custom module** | `local/modules/<vendor>.<module>/` |
| **Site template files** | `local/templates/<template.name>/` |
| **Event handlers / hooks** | `local/php_interface/init.php` |
| **Module settings** | `local/modules/<vendor>.<module>/options.php` |
| **D7 module classes** | `local/modules/<vendor>.<module>/lib/` |

## Standard Bitrix Component Locations

| Component | Namespace |
|-----------|-----------|
| News/Articles | `bitrix:news`, `bitrix:news.list`, `bitrix:news.detail` |
| Catalog | `bitrix:catalog`, `bitrix:catalog.section`, `bitrix:catalog.element` |
| Search | `bitrix:search.page`, `bitrix:search.title` |
| Forms | `bitrix:form.result.new` |
| Auth | `bitrix:system.auth.form` |
| Menu | `bitrix:menu` |

## Documentation

- **General**: `instructions/knowledge.md`
- **D7 API**: `instructions/bitrix/d7-api.md`
- **Old kernel**: `instructions/bitrix/old-kernel.md`
- **Components**: `instructions/bitrix/components.md`
- **Modules**: `instructions/bitrix/modules.md`
- **ORM**: `instructions/bitrix/orm.md`
- **Events**: `instructions/bitrix/events.md`
