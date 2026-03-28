# HighloadBlock (HLBlock)

HighloadBlock — таблица произвольных данных с D7 ORM интерфейсом, без инфоблоков.

```php
\Bitrix\Main\Loader::includeModule('highloadblock');

// Получить DataManager класс по ID HLBlock
$hlblock     = \Bitrix\Highloadblock\HighloadBlockTable::getById(1)->fetch();
$entity      = \Bitrix\Highloadblock\HighloadBlockTable::compileEntity($hlblock);
$entityClass = $entity->getDataClass();

// По NAME (удобнее)
$hlblock     = \Bitrix\Highloadblock\HighloadBlockTable::getRow([
    'filter' => ['=NAME' => 'MyHlBlock'],
]);
$entity      = \Bitrix\Highloadblock\HighloadBlockTable::compileEntity($hlblock);
$entityClass = $entity->getDataClass();
```

## CRUD операции

```php
// Список
$result = $entityClass::getList([
    'filter' => ['=UF_ACTIVE' => 'Y'],
    'select' => ['ID', 'UF_NAME', 'UF_CODE', 'UF_SORT'],
    'order'  => ['UF_SORT' => 'ASC'],
    'limit'  => 50,
]);
while ($row = $result->fetch()) { ... }

// Один элемент
$row = $entityClass::getRow([
    'filter' => ['=UF_CODE' => 'my-code'],
]);

// Создать
$result = $entityClass::add([
    'UF_NAME' => 'Значение',
    'UF_CODE' => 'code',
    'UF_ACTIVE' => 'Y',
]);
$newId = $result->getId();

// Обновить
$entityClass::update($id, ['UF_NAME' => 'Новое значение']);

// Удалить
$entityClass::delete($id);
```

## Поля HLBlock

Поля HLBlock создаются в админке как пользовательские поля (`UF_*`). Типы:
- `String` → `UF_MY_FIELD`
- `Integer`, `Float`, `Boolean`
- `DateTime`, `Date`
- `File`
- `Enumeration` — список значений
- `iblock_element`, `iblock_section` — привязка к инфоблокам

## Кэширование entity класса

```php
// Чтобы не вызывать compileEntity каждый раз — кэшировать в статику
class HlBlockHelper
{
    private static array $cache = [];

    public static function getClass(string $name): string
    {
        if (!isset(self::$cache[$name])) {
            \Bitrix\Main\Loader::includeModule('highloadblock');
            $hlblock = \Bitrix\Highloadblock\HighloadBlockTable::getRow([
                'filter' => ['=NAME' => $name],
            ]);
            $entity = \Bitrix\Highloadblock\HighloadBlockTable::compileEntity($hlblock);
            self::$cache[$name] = $entity->getDataClass();
        }
        return self::$cache[$name];
    }
}

$class = HlBlockHelper::getClass('MyHlBlock');
$rows = $class::getList([...]);
```
