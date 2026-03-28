# Кэширование

## В компоненте (стандартный способ)

```php
// component.php
if ($this->startResultCache()) {
    \Bitrix\Main\Loader::includeModule('iblock');
    $GLOBALS['CACHE_MANAGER']->RegisterTag('iblock_id_' . $this->arParams['IBLOCK_ID']);
    $this->arResult = $this->getData();
    $this->includeComponentTemplate();
    $this->endResultCache();
}

// Сбросить кэш компонента вручную
$this->clearResultCache();
```

## В произвольном коде (тегированный кэш)

```php
$cache      = \Bitrix\Main\Application::getInstance()->getCache();
$taggedCache = \Bitrix\Main\Application::getInstance()->getTaggedCache();

$cacheId  = 'my_key_' . $someParam;
$cacheDir = '/mymodule/';
$cacheTtl = 3600;

if ($cache->initCache($cacheTtl, $cacheId, $cacheDir)) {
    $data = $cache->getVars();
} else {
    $taggedCache->startTagCache($cacheDir);
    $taggedCache->registerTag('iblock_id_' . $iblockId);

    $data = ['items' => [/* дорогой запрос */]];

    $taggedCache->endTagCache();
    $cache->startDataCache($cacheTtl, $cacheId, $cacheDir);
    $cache->endDataCache($data);
}
```

## Сброс кэша вручную

```php
// По тегу (Битрикс сам сбрасывает теги инфоблоков при изменении элементов)
\Bitrix\Main\TaggedCache::clearByTag('iblock_id_' . $iblockId);

// Всего кэша сайта (осторожно)
BXClearCache(true, '/');
```

## Параметры компонента

| Параметр | Значение |
|----------|---------|
| `CACHE_TYPE` | `A` — автоматически, `N` — без кэша |
| `CACHE_TIME` | секунды (3600 = 1 час) |
