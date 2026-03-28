---
name: navigate-bus-project
description: Understand the 1C-Bitrix (БУС) project structure. Use this skill to find where specific code lives — components, modules, templates, event hooks.
---

# Navigate БУС Project

## Where custom code lives

**Rule: ALL custom code goes into `local/`. Never touch `bitrix/`.**

| What | Where |
|------|-------|
| Custom component | `local/components/<vendor>/<name>/` |
| Override standard component template | `local/components/bitrix/<name>/templates/<tpl>/` |
| Override component inside site template | `local/templates/<tpl>/components/bitrix/<name>/` |
| Custom module | `local/modules/<vendor>.<module>/` |
| Site template | `local/templates/<template.name>/` |
| Event handlers, hooks | `local/php_interface/init.php` |
| Module D7 classes | `local/modules/<vendor>.<module>/lib/` |

## Custom component structure

```
local/components/myvendor/myname/
├── component.php        — logic
├── .parameters.php      — admin UI params
├── .description.php     — component description
└── templates/
    └── .default/
        └── template.php — HTML
```

## Custom module structure

```
local/modules/myvendor.mymodule/
├── install/
│   ├── index.php        — DoInstall / DoUninstall
│   └── db/mysql/
│       ├── install.sql
│       └── uninstall.sql
├── lib/                 — D7 classes (PSR-4)
├── include.php          — runs on Loader::includeModule()
└── .settings.php        — autoloader config
```

## Site template structure

```
local/templates/<name>/
├── header.php / footer.php
├── styles.css / script.js
├── components/          — component template overrides
└── page_templates/      — page type templates
```

## Documentation

- `instructions/knowledge.md` — central knowledge hub
- `instructions/bitrix/knowledge.md` — D7 vs old kernel decision guide
- `instructions/bitrix/components.md` — component development
- `instructions/bitrix/modules.md` — module development
- `instructions/bitrix/old-kernel.md` — CIBlock, CUser, CFile, etc.
- `instructions/bitrix/d7-api.md` — Application, Context, IO, ORM
- `instructions/bitrix/orm.md` — DataManager, Query
- `instructions/bitrix/events.md` — event system
