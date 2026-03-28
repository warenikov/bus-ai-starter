---
name: implement-bus-features
description: Implement common 1C-Bitrix tasks — iblock element/section operations, user management, caching, sending mail, working with properties. Use for typical Bitrix development tasks.
---

# Implement БУС Features

## Инфоблоки: типовые операции

### Получить список элементов с фильтром
```php
\Bitrix\Main\Loader::includeModule('iblock');

$rsElements = CIBlockElement::GetList(
    ['SORT' => 'ASC'],
    ['IBLOCK_ID' => $iblockId, 'ACTIVE' => 'Y', 'SECTION_ID' => $sectionId],
    false,
    ['nPageSize' => 20],
    ['ID', 'NAME', 'CODE', 'PREVIEW_TEXT', 'PREVIEW_PICTURE', 'DETAIL_PAGE_URL', 'PROPERTY_*']
);
while ($arElement = $rsElements->GetNext()) {
    // $arElement['PROPERTY_MY_PROP_VALUE']
}
```

### Получить детальный элемент
```php
$rsElement = CIBlockElement::GetList(
    [],
    ['IBLOCK_ID' => $iblockId, 'CODE' => $code, 'ACTIVE' => 'Y'],
    false,
    ['nTopCount' => 1],
    ['ID', 'NAME', 'DETAIL_TEXT', 'DETAIL_PICTURE', 'PROPERTY_*']
);
if ($arElement = $rsElement->GetNext()) {
    // работа с $arElement
}
```

### Получить элементы с ценами (каталог)
```php
\Bitrix\Main\Loader::includeModule('iblock');
\Bitrix\Main\Loader::includeModule('catalog');

$rsElements = CIBlockElement::GetList(
    ['SORT' => 'ASC'],
    ['IBLOCK_ID' => $iblockId, 'ACTIVE' => 'Y'],
    false, false,
    ['ID', 'NAME', 'CATALOG_PRICE_1', 'CATALOG_CURRENCY_1'] // PRICE_1 — базовый тип цены
);
```

### Создать/обновить элемент
```php
$oElement = new CIBlockElement;

// Создать
$id = $oElement->Add([
    'IBLOCK_ID'    => $iblockId,
    'NAME'         => 'Название',
    'ACTIVE'       => 'Y',
    'CODE'         => 'element-code',
    'PREVIEW_TEXT' => 'Краткое',
    'DETAIL_TEXT'  => 'Детальное',
    'PROPERTY_VALUES' => [
        'MY_PROP' => 'значение',
    ],
]);

// Обновить только свойства
CIBlockElement::SetPropertyValuesEx($id, $iblockId, [
    'MY_PROP' => 'новое значение',
]);
```

---

## Разделы инфоблока

```php
// Получить дерево разделов
$rsSections = CIBlockSection::GetTreeList(
    ['IBLOCK_ID' => $iblockId, 'ACTIVE' => 'Y'],
    ['ID', 'NAME', 'CODE', 'DEPTH_LEVEL', 'SECTION_PAGE_URL']
);
while ($arSection = $rsSections->GetNext()) {
    echo str_repeat('—', $arSection['DEPTH_LEVEL']) . ' ' . $arSection['NAME'];
}

// Цепочка разделов (breadcrumb)
$rsPath = CIBlockSection::GetSectionIDByCode($sectionCode, $iblockId);
```

---

## Пользователи

### Создать пользователя и добавить в группу
```php
$oUser = new CUser;
$userId = $oUser->Add([
    'LOGIN'            => 'user123',
    'PASSWORD'         => 'password',
    'CONFIRM_PASSWORD' => 'password',
    'EMAIL'            => 'user@example.com',
    'NAME'             => 'Иван',
    'LAST_NAME'        => 'Иванов',
    'ACTIVE'           => 'Y',
    'GROUP_ID'         => [2], // зарегистрированные пользователи
]);
```

### Найти пользователя по email
```php
$rsUser = CUser::GetList(
    ($by = 'id'), ($order = 'asc'),
    ['EMAIL' => 'user@example.com'],
    ['FIELDS' => ['ID', 'LOGIN', 'NAME', 'LAST_NAME', 'ACTIVE']]
);
$arUser = $rsUser->Fetch();
```

### D7: работа с пользователями
```php
$user = \Bitrix\Main\UserTable::getRow([
    'filter' => ['=EMAIL' => 'user@example.com'],
    'select' => ['ID', 'LOGIN', 'NAME', 'LAST_NAME'],
]);
```

---

## Отправка почты

```php
// Через почтовое событие (правильный способ)
\Bitrix\Main\Mail\Event::send([
    'EVENT_NAME' => 'NEW_ORDER_NOTIFICATION',
    'LID'        => SITE_ID,
    'C_FIELDS'   => [
        'ORDER_ID'   => $orderId,
        'USER_NAME'  => $userName,
        'USER_EMAIL' => $userEmail,
    ],
]);
```

---

## Кэш

### Тегированный кэш (рекомендуется)
```php
$cache = \Bitrix\Main\Application::getInstance()->getCache();
$taggedCache = \Bitrix\Main\Application::getInstance()->getTaggedCache();

$cacheId  = 'my_data_' . $someParam;
$cacheDir = '/my_module/';

if ($cache->initCache(3600, $cacheId, $cacheDir)) {
    $data = $cache->getVars();
} else {
    $taggedCache->startTagCache($cacheDir);
    $taggedCache->registerTag('iblock_id_' . $iblockId);

    // ... получить данные ...
    $data = ['items' => [...]];

    $taggedCache->endTagCache();
    $cache->startDataCache(3600, $cacheId, $cacheDir);
    $cache->endDataCache($data);
}
```

### Сброс кэша по тегу
```php
// Битрикс сам сбрасывает кэш по тегам инфоблоков при изменении элементов
// Вручную:
\Bitrix\Main\TaggedCache::clearByTag('iblock_id_' . $iblockId);
```

---

## Работа с файлами и изображениями

```php
// Путь к файлу
$src = CFile::GetPath($fileId); // /upload/...

// Resize с кэшированием
$resized = CFile::ResizeImageGet($fileId, ['width' => 400, 'height' => 300],
    BX_RESIZE_IMAGE_PROPORTIONAL, true);
// $resized['src']

// Информация о файле
$arFile = CFile::GetFileArray($fileId);
// $arFile['SRC'], $arFile['WIDTH'], $arFile['HEIGHT']
```

---

## Работа с сессией

```php
// Стандартная PHP-сессия (инициализирована Битриксом)
$_SESSION['my_key'] = 'value';
$value = $_SESSION['my_key'] ?? null;

// D7
$session = \Bitrix\Main\Application::getInstance()->getSession();
$session->set('my_key', 'value');
$value = $session->get('my_key');
```

---

## HighloadBlock (HLBlock)

```php
\Bitrix\Main\Loader::includeModule('highloadblock');

// Получить DataManager по ID или имени HLBlock
$hlblock  = \Bitrix\Highloadblock\HighloadBlockTable::getById(1)->fetch();
$entity   = \Bitrix\Highloadblock\HighloadBlockTable::compileEntity($hlblock);
$entityClass = $entity->getDataClass();

// Запрос
$result = $entityClass::getList([
    'filter' => ['=UF_ACTIVE' => 'Y'],
    'select' => ['ID', 'UF_NAME', 'UF_CODE'],
    'order'  => ['UF_SORT' => 'ASC'],
]);
while ($row = $result->fetch()) { ... }

// Добавить запись
$entityClass::add(['UF_NAME' => 'Значение', 'UF_CODE' => 'code']);
```
