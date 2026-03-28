---
name: develop-bus-template
description: Develop 1C-Bitrix site templates — header/footer, page templates, component overrides within a template. Use when working with site template files.
---

# Develop БУС Site Template

## Structure

```
local/templates/<template.name>/
├── header.php             — шапка сайта
├── footer.php             — подвал сайта
├── .left.php              — левая колонка (опционально)
├── .right.php             — правая колонка (опционально)
├── styles.css             — стили шаблона
├── script.js              — скрипты шаблона
├── images/                — изображения шаблона
├── components/            — переопределение шаблонов компонентов
│   └── bitrix/
│       └── <component.name>/
│           └── <template>/
│               └── template.php
├── page_templates/        — шаблоны страниц для создания новых страниц
│   ├── .default.php
│   └── .left_col.php
└── .top.php               — опционально, выводится вверху области контента
```

## header.php — типовая структура

```php
<?php
if (!defined('B_PROLOG_INCLUDED') || B_PROLOG_INCLUDED !== true) die();

// Задание свойств шаблона
$this->setFrameMode(true); // для композита (опционально)
?>
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?= $APPLICATION->ShowTitle() ?></title>
    <?= $APPLICATION->ShowHead() ?>
    <link rel="stylesheet" href="<?= $this->GetFolder() ?>/styles.css">
</head>
<body>
    <header>
        <?php $APPLICATION->IncludeComponent('bitrix:menu', '.default', [
            'ROOT_MENU_TYPE' => 'top',
            'MAX_LEVEL'      => 2,
        ]); ?>
    </header>
    <main>
```

## footer.php — типовая структура

```php
<?php
if (!defined('B_PROLOG_INCLUDED') || B_PROLOG_INCLUDED !== true) die();
?>
    </main>
    <footer>
        <p>&copy; <?= date('Y') ?> <?= $APPLICATION->GetPageProperty('site_name') ?></p>
    </footer>
    <?= $APPLICATION->ShowPanel() ?>
    <script src="<?= $this->GetFolder() ?>/script.js"></script>
</body>
</html>
```

## Полезные вызовы в шаблоне

```php
// Папка шаблона (для путей к assets)
$this->GetFolder(); // /local/templates/my_template

// Заголовок страницы
$APPLICATION->ShowTitle();        // вывести
$APPLICATION->GetTitle();         // получить строкой

// Мета-теги
$APPLICATION->ShowMeta('keywords');
$APPLICATION->ShowMeta('description');

// Head секция (стили, скрипты, мета)
$APPLICATION->ShowHead();

// Панель управления (для авторизованных)
$APPLICATION->ShowPanel();

// Breadcrumbs
$APPLICATION->ShowNavChain();

// Включить компонент
$APPLICATION->IncludeComponent('bitrix:menu', '.default', [...]);
```

## Переопределение шаблона компонента в рамках сайтового шаблона

```
local/templates/my_template/components/bitrix/news.list/.default/template.php
```

Такой шаблон применяется автоматически, когда сайт использует шаблон `my_template`.

## page_templates/.default.php — шаблон страницы

```php
<?php
if (!defined('B_PROLOG_INCLUDED') || B_PROLOG_INCLUDED !== true) die();

// Описание шаблона страницы
$arTemplate = [
    'NAME' => 'Страница без колонок',
];
?>
<?php $APPLICATION->IncludeFile(
    $DOCUMENT_ROOT . '/local/templates/' . SITE_TEMPLATE_ID . '/header.php',
    [], ['SHOW_BORDER' => false]
); ?>

<div class="container">
    <?php $APPLICATION->IncludeComponent('bitrix:breadcrumb', '.default', [
        'SITE_ID'          => SITE_ID,
        'START_FROM'       => 0,
        'PATH'             => '',
        'HIDE_ON_MAINPAGE' => 'Y',
    ]); ?>

    <?php $APPLICATION->ShowViewContent('main'); ?>
</div>

<?php $APPLICATION->IncludeFile(
    $DOCUMENT_ROOT . '/local/templates/' . SITE_TEMPLATE_ID . '/footer.php',
    [], ['SHOW_BORDER' => false]
); ?>
```
