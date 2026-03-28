---
name: develop-bus-component
description: Develop 1C-Bitrix components — create custom components, override standard component templates, work with caching and AJAX. Use when creating or modifying any Bitrix component.
---

# Develop БУС Component

## Minimal custom component

```php
// local/components/myvendor/myname/component.php
if (!defined('B_PROLOG_INCLUDED') || B_PROLOG_INCLUDED !== true) die();

class MyVendorMyComponent extends CBitrixComponent
{
    public function onPrepareComponentParams($arParams): array
    {
        $arParams['IBLOCK_ID'] = (int)($arParams['IBLOCK_ID'] ?? 0);
        return $arParams;
    }

    public function executeComponent(): void
    {
        if ($this->startResultCache()) {
            $this->arResult = $this->getData();
            $this->includeComponentTemplate();
            $this->endResultCache();
        }
    }

    private function getData(): array
    {
        \Bitrix\Main\Loader::includeModule('iblock');
        // ... queries ...
        return ['ITEMS' => []];
    }
}

$component = new MyVendorMyComponent();
$component->initComponent('myvendor:myname');
$component->executeComponent();
```

```php
// templates/.default/template.php
if (!defined('B_PROLOG_INCLUDED') || B_PROLOG_INCLUDED !== true) die();
foreach ($arResult['ITEMS'] as $item): ?>
    <div><?= htmlspecialchars($item['NAME']) ?></div>
<?php endforeach;
```

```php
// Include on page
$APPLICATION->IncludeComponent('myvendor:myname', '.default', [
    'IBLOCK_ID'  => 5,
    'CACHE_TYPE' => 'A',
    'CACHE_TIME' => 3600,
]);
```

## Override standard component template

```
local/components/bitrix/news.list/templates/.default/template.php
```
Copy original from `bitrix/components/bitrix/news.list/templates/.default/template.php` and edit.

Or inside a site template:
```
local/templates/<site_tpl>/components/bitrix/news.list/.default/template.php
```

## Caching with tag invalidation

```php
if ($this->startResultCache()) {
    \Bitrix\Main\Loader::includeModule('iblock');
    $GLOBALS['CACHE_MANAGER']->RegisterTag('iblock_id_' . $this->arParams['IBLOCK_ID']);
    $this->arResult = $this->getData();
    $this->includeComponentTemplate();
    $this->endResultCache();
}
```

## Details

- [Parameters file (.parameters.php)](./parameters.md)
- [AJAX in components](./ajax.md)
- [Complex components (SEF/detail pages)](./complex.md)
- Full reference: `instructions/bitrix/components.md`
