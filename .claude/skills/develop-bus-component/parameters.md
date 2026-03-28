# Component Parameters (.parameters.php)

```php
<?php
if (!defined('B_PROLOG_INCLUDED') || B_PROLOG_INCLUDED !== true) die();

$arComponentParameters = [
    'GROUPS' => [
        'SETTINGS' => ['NAME' => 'Настройки'],
    ],
    'PARAMETERS' => [
        'IBLOCK_TYPE' => [
            'NAME'   => 'Тип инфоблока',
            'TYPE'   => 'STRING',
            'GROUPS' => 'SETTINGS',
        ],
        'IBLOCK_ID' => [
            'NAME'   => 'ID инфоблока',
            'TYPE'   => 'NUMBER',
            'GROUPS' => 'SETTINGS',
        ],
        'COUNT' => [
            'NAME'    => 'Количество элементов',
            'TYPE'    => 'NUMBER',
            'DEFAULT' => 10,
            'GROUPS'  => 'SETTINGS',
        ],
        'CACHE_TYPE' => ['DEFAULT' => 'A'],
        'CACHE_TIME' => ['DEFAULT' => 3600],
    ],
];
```

## Parameter types

| Type | Description |
|------|-------------|
| `STRING` | Text input |
| `NUMBER` | Numeric input |
| `CHECKBOX` | Y/N checkbox |
| `LIST` => `['values' => [...]]` | Dropdown list |
| `CUSTOM` | Custom editor |
