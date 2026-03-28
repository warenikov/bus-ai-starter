---
name: develop-bus-module
description: Develop custom 1C-Bitrix modules — create module structure, install/uninstall handlers, D7 classes, admin options page. Use when creating a new custom module.
---

# Develop БУС Module

## Quick Reference

- Module location: `local/modules/<vendor>.<module>/`
- Full docs: `instructions/bitrix/modules.md`

## Minimal Module Structure

```
local/modules/myvendor.mymodule/
├── install/
│   ├── index.php      ← install/uninstall class
│   └── db/mysql/
│       ├── install.sql
│       └── uninstall.sql
├── lib/               ← D7 classes (auto-loaded)
├── include.php        ← runs on Loader::includeModule()
└── .settings.php      ← PSR-4 autoloader config
```

## install/index.php Skeleton

```php
<?php
use Bitrix\Main\ModuleManager;
use Bitrix\Main\EventManager;

class myvendor_mymodule extends CModule
{
    public $MODULE_ID = 'myvendor.mymodule';
    public $MODULE_VERSION = '1.0.0';
    public $MODULE_VERSION_DATE = '2024-01-01 00:00:00';
    public $MODULE_NAME = 'My Module';

    public function DoInstall(): bool
    {
        $this->InstallDB();
        $this->InstallEvents();
        ModuleManager::registerModule($this->MODULE_ID);
        return true;
    }

    public function DoUninstall(): bool
    {
        $this->UnInstallEvents();
        $this->UnInstallDB();
        ModuleManager::unRegisterModule($this->MODULE_ID);
        return true;
    }

    public function InstallDB(): void
    {
        global $DB;
        $DB->RunSQLBatch(__DIR__ . '/db/mysql/install.sql');
    }

    public function UnInstallDB(): void
    {
        global $DB;
        $DB->RunSQLBatch(__DIR__ . '/db/mysql/uninstall.sql');
    }

    public function InstallEvents(): void
    {
        EventManager::getInstance()->registerEventHandler(
            'main', 'OnAfterUserAdd',
            $this->MODULE_ID, 'MyVendor\MyModule\UserHandler', 'onAfterAdd'
        );
    }

    public function UnInstallEvents(): void
    {
        EventManager::getInstance()->unRegisterEventHandler(
            'main', 'OnAfterUserAdd',
            $this->MODULE_ID, 'MyVendor\MyModule\UserHandler', 'onAfterAdd'
        );
    }
}
```

## .settings.php — PSR-4 autoloader

```php
<?php
return [
    'autoload' => [
        'value' => [
            'psr4' => ['MyVendor\\MyModule\\' => 'lib/'],
        ],
    ],
];
```

## include.php

```php
<?php
// Nothing required here if using .settings.php for autoloading
// Use for runtime initialization if needed
```

## Using the module

```php
\Bitrix\Main\Loader::includeModule('myvendor.mymodule');
$result = \MyVendor\MyModule\MyEntityTable::getList([...]);
```
