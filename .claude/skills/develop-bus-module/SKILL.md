---
name: develop-bus-module
description: Develop custom 1C-Bitrix modules — module structure, install/uninstall, D7 classes, admin options page, event registration. Use when creating a new custom module in local/modules/.
---

# Develop БУС Module

## Module location

```
local/modules/myvendor.mymodule/
├── install/
│   ├── index.php           — DoInstall / DoUninstall
│   └── db/mysql/
│       ├── install.sql
│       └── uninstall.sql
├── lib/                    — D7 classes (PSR-4 auto-loaded)
├── include.php             — runs on Loader::includeModule()
└── .settings.php           — autoloader config
```

## .settings.php — PSR-4 autoloader

```php
<?php
return [
    'autoload' => ['value' => ['psr4' => ['MyVendor\\MyModule\\' => 'lib/']]],
];
```

## install/index.php skeleton

```php
<?php
use Bitrix\Main\ModuleManager;
use Bitrix\Main\EventManager;

class myvendor_mymodule extends CModule
{
    public $MODULE_ID          = 'myvendor.mymodule';
    public $MODULE_VERSION     = '1.0.0';
    public $MODULE_VERSION_DATE = '2024-01-01 00:00:00';
    public $MODULE_NAME        = 'My Module';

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

## Using the module

```php
\Bitrix\Main\Loader::includeModule('myvendor.mymodule');
$result = \MyVendor\MyModule\MyEntityTable::getList([...]);
```

## Details

- [DataManager (ORM table class)](./orm-table.md)
- [Admin options page (options.php)](./options.md)
- Full reference: `instructions/bitrix/modules.md`
