# PHP-практики для Битрикс-проектов

## Правила работы с кодом

### Что делать
- Весь кастомный код — только в `local/`
- Использовать D7 API (`\Bitrix\Main\*`) как основной
- Проверять подключение модуля через `Loader::includeModule()`
- Использовать ORM для работы с БД
- Кэшировать тяжёлые запросы

### Что не делать
- Не редактировать файлы в `bitrix/`
- Не использовать прямые SQL-запросы без крайней необходимости
- Не выводить ошибки напрямую в production (использовать логирование)
- Не хранить пароли и ключи в коде

---

## Работа с константами Битрикс

```php
// Всегда доступны после загрузки ядра
SITE_ID;          // ID текущего сайта ('s1')
SITE_DIR;         // корень сайта ('/')
SITE_CHARSET;     // кодировка ('UTF-8')
LANGUAGE_ID;      // язык ('ru')
BX_ROOT;          // '/bitrix'
DOCUMENT_ROOT;    // абсолютный путь к корню сайта
SERVER_NAME;      // домен сервера

// Пути
$_SERVER['DOCUMENT_ROOT'] . '/local/'; // абсолютный путь
```

---

## Безопасность вывода

```php
// HTML-сущности
echo htmlspecialchars($value, ENT_QUOTES, 'UTF-8');

// В Битрикс есть хелпер
echo \Bitrix\Main\Text\HtmlFilter::encode($value);

// Для JSON
echo json_encode($data, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
```

---

## Языковые файлы

```php
// Загрузить языковые сообщения
\Bitrix\Main\Localization\Loc::loadMessages(__FILE__);

// Получить строку
$message = \Bitrix\Main\Localization\Loc::getMessage('MY_MESSAGE_KEY');

// В файле lang/ru/myfile.php:
$MESS['MY_MESSAGE_KEY'] = 'Моё сообщение';
$MESS['MY_MESSAGE_WITH_PARAM'] = 'Привет, #NAME#!';

// С подстановкой параметров
$text = \Bitrix\Main\Localization\Loc::getMessage('MY_MESSAGE_WITH_PARAM', ['#NAME#' => 'Иван']);
```

---

## Логирование

```php
// Запись в лог Битрикс
\Bitrix\Main\Diag\Debug::dumpToFile($data, 'label', '/bitrix/debug.log');

// В development режиме
\Bitrix\Main\Diag\Debug::writeToFile($data, 'label', '/local/debug.log');

// Стандартный PHP-лог
error_log('My error: ' . print_r($data, true));
```

---

## Отладка (только dev)

```php
// Дамп переменной (вывод на страницу)
\Bitrix\Main\Diag\Debug::dump($variable);

// Замер времени
$timer = \Bitrix\Main\Diag\Debug::startTimeLabel('my_operation');
// ... код ...
\Bitrix\Main\Diag\Debug::endTimeLabel('my_operation');
```

---

## Проверка прав доступа

```php
global $USER;

// Авторизован ли
if (!$USER->IsAuthorized()) {
    LocalRedirect('/login/');
}

// Администратор
if (!$USER->IsAdmin()) {
    $APPLICATION->AuthForm('Нет доступа');
}

// Проверка конкретного права
// (зависит от модуля, обычно через CModule или свою логику)
```
