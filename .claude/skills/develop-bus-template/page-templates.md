# Page Templates (page_templates/)

Page templates define the layout for new pages created in the admin file manager.

```
local/templates/<name>/page_templates/
├── .default.php       — default (no columns)
└── .left_col.php      — with left column (optional)
```

## .default.php

```php
<?php
if (!defined('B_PROLOG_INCLUDED') || B_PROLOG_INCLUDED !== true) die();
$arTemplate = ['NAME' => 'Страница без колонок'];
?>
<?php require($_SERVER['DOCUMENT_ROOT'] . '/local/templates/' . SITE_TEMPLATE_ID . '/header.php'); ?>

<div class="container">
    <?php $APPLICATION->ShowViewContent('main'); ?>
</div>

<?php require($_SERVER['DOCUMENT_ROOT'] . '/local/templates/' . SITE_TEMPLATE_ID . '/footer.php'); ?>
```

## $APPLICATION->ShowViewContent('main')

Outputs the page content defined in the `.php` page file via:
```php
$APPLICATION->SetViewContent('main', ob_get_clean());
// or simply — content between header/footer include calls
```
