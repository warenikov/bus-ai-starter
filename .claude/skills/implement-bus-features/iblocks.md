# Инфоблоки: элементы и разделы

```php
\Bitrix\Main\Loader::includeModule('iblock');
```

## Элементы

### Список с фильтром
```php
$rsElements = CIBlockElement::GetList(
    ['SORT' => 'ASC'],
    [
        'IBLOCK_ID'   => $iblockId,
        'ACTIVE'      => 'Y',
        'SECTION_ID'  => $sectionId,   // опционально
        'PROPERTY_CODE' => 'value',    // фильтр по свойству
    ],
    false,
    ['nPageSize' => 20],
    ['ID', 'NAME', 'CODE', 'PREVIEW_TEXT', 'PREVIEW_PICTURE',
     'DETAIL_PAGE_URL', 'PROPERTY_MY_PROP'] // PROPERTY_* — конкретные свойства
);
while ($arElement = $rsElements->GetNext()) {
    // $arElement['PROPERTY_MY_PROP_VALUE']
    // $arElement['PROPERTY_MY_PROP_ENUM_ID'] — для списков
}
```

### Один элемент по CODE
```php
$rsElement = CIBlockElement::GetList(
    [],
    ['IBLOCK_ID' => $iblockId, 'CODE' => $code, 'ACTIVE' => 'Y'],
    false,
    ['nTopCount' => 1],
    ['ID', 'NAME', 'DETAIL_TEXT', 'PROPERTY_*']
);
$arElement = $rsElement->GetNext();
```

### Элемент по ID (с полными свойствами)
```php
$rsElement = CIBlockElement::GetByID($elementId);
$obElement = $rsElement->GetNextElement();
$arFields  = $obElement->GetFields();
$arProps   = $obElement->GetProperties();
```

### Создать элемент
```php
$oElement = new CIBlockElement;
$newId = $oElement->Add([
    'IBLOCK_ID'    => $iblockId,
    'NAME'         => 'Название',
    'ACTIVE'       => 'Y',
    'CODE'         => 'element-code',
    'SORT'         => 100,
    'PREVIEW_TEXT' => 'Краткое описание',
    'DETAIL_TEXT'  => 'Полное описание',
    'PROPERTY_VALUES' => [
        'MY_PROP'      => 'значение',
        'MULTI_PROP'   => ['val1', 'val2'], // множественное
    ],
]);
if (!$newId) {
    $error = $oElement->LAST_ERROR;
}
```

### Обновить элемент
```php
$oElement = new CIBlockElement;
$oElement->Update($elementId, ['NAME' => 'Новое название', 'ACTIVE' => 'Y']);

// Только свойства
CIBlockElement::SetPropertyValuesEx($elementId, $iblockId, [
    'MY_PROP' => 'новое значение',
]);
```

### Удалить элемент
```php
CIBlockElement::Delete($elementId);
```

---

## Разделы

### Список разделов
```php
$rsSections = CIBlockSection::GetList(
    ['SORT' => 'ASC'],
    ['IBLOCK_ID' => $iblockId, 'ACTIVE' => 'Y'],
    false,
    ['ID', 'NAME', 'CODE', 'DEPTH_LEVEL', 'SECTION_PAGE_URL']
);
while ($arSection = $rsSections->Fetch()) { ... }
```

### Дерево разделов
```php
$rsSections = CIBlockSection::GetTreeList(
    ['IBLOCK_ID' => $iblockId, 'ACTIVE' => 'Y'],
    ['ID', 'NAME', 'CODE', 'DEPTH_LEVEL']
);
while ($arSection = $rsSections->GetNext()) {
    echo str_repeat('—', $arSection['DEPTH_LEVEL']) . ' ' . $arSection['NAME'];
}
```

### Создать раздел
```php
$oSection = new CIBlockSection;
$sectionId = $oSection->Add([
    'IBLOCK_ID'       => $iblockId,
    'IBLOCK_SECTION_ID' => null, // ID родительского раздела или null
    'NAME'            => 'Раздел',
    'CODE'            => 'section-code',
    'ACTIVE'          => 'Y',
    'SORT'            => 100,
]);
```

---

## Свойства инфоблока

```php
// Типы свойств
// S — строка, N — число, L — список, F — файл, G — привязка к разделам, E — привязка к элементам
// USER_TYPE = 'DateTime', 'HTML', 'Money', 'TopicID'

$rsProps = CIBlockProperty::GetList(['SORT' => 'ASC'], ['IBLOCK_ID' => $iblockId]);
while ($arProp = $rsProps->Fetch()) {
    // $arProp['CODE'], $arProp['PROPERTY_TYPE'], $arProp['USER_TYPE']
}
```
