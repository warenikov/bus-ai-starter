<?php
// local/php_interface/init.php
// Этот файл подключается при каждом запросе.
// Используй его для регистрации обработчиков событий и подключения модулей.

use Bitrix\Main\EventManager;
use Bitrix\Main\Loader;

// Пример регистрации обработчика события D7:
// EventManager::getInstance()->addEventHandler(
//     'iblock',
//     'OnAfterIBlockElementAdd',
//     function(\Bitrix\Main\Event $event) {
//         // обработка события
//     }
// );

// Пример регистрации обработчика события старым способом:
// AddEventHandler('iblock', 'OnAfterIBlockElementAdd', 'MyHandlerFunction');
// function MyHandlerFunction(&$arFields) { ... }

// Пример подключения кастомного модуля:
// Loader::includeModule('myvendor.mymodule');
