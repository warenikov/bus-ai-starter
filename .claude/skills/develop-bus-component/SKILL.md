---
name: develop-bus-component
description: Develop 1C-Bitrix components — create custom components, override standard component templates, work with caching and AJAX. Use when creating or modifying any Bitrix component.
---

# Develop БУС Components

## Quick Reference

- Custom components → `local/components/<vendor>/<name>/`
- Override standard template → `local/components/bitrix/<name>/templates/<tpl>/`
- Override in site template → `local/templates/<tpl>/components/bitrix/<name>/`
- Full docs: `instructions/bitrix/components.md`

## Creating a Custom Component

### 1. Minimal structure
```
local/components/myvendor/mycomponent/
├── component.php
├── .parameters.php
├── .description.php
└── templates/
    └── .default/
        └── template.php
```

### 2. component.php (OOP style)
```php
<?php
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
$component->initComponent('myvendor:mycomponent');
$component->executeComponent();
```

### 3. templates/.default/template.php
```php
<?php if (!defined('B_PROLOG_INCLUDED') || B_PROLOG_INCLUDED !== true) die(); ?>
<?php foreach ($arResult['ITEMS'] as $item): ?>
    <div><?= htmlspecialchars($item['NAME']) ?></div>
<?php endforeach; ?>
```

### 4. Include in page
```php
$APPLICATION->IncludeComponent('myvendor:mycomponent', '.default', [
    'IBLOCK_ID'  => 5,
    'CACHE_TYPE' => 'A',
    'CACHE_TIME' => 3600,
]);
```

## Overriding Standard Component Template

```bash
# Create override directory
mkdir -p local/components/bitrix/news.list/templates/.default/
# Copy original template and modify
cp bitrix/components/bitrix/news.list/templates/.default/template.php \
   local/components/bitrix/news.list/templates/.default/template.php
```

## Caching Best Practices

```php
// Standard cache with tag invalidation
if ($this->startResultCache()) {
    \Bitrix\Main\Loader::includeModule('iblock');
    // ... load data ...
    $GLOBALS['CACHE_MANAGER']->RegisterTag('iblock_id_' . $this->arParams['IBLOCK_ID']);
    $this->includeComponentTemplate();
    $this->endResultCache();
}
```
