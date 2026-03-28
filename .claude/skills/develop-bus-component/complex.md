# Complex Components (SEF / List+Detail)

Complex components manage multiple pages (list + detail) via SEF (ЧПУ).

## Typical structure

```
local/components/myvendor/myname/
├── component.php
└── templates/
    └── .default/
        ├── template.php          — switches between pages
        ├── news_list.php         — list page template
        └── news_detail.php       — detail page template
```

## component.php skeleton

```php
if (!defined('B_PROLOG_INCLUDED') || B_PROLOG_INCLUDED !== true) die();

$defaultUrlTemplates = [
    'list'   => 'index.php',
    'detail' => '#ELEMENT_CODE#/',
];

$variables = [];
$urlTemplates = CComponentEngine::MakeComponentUrlTemplates(
    $defaultUrlTemplates,
    $arParams['SEF_URL_TEMPLATES']
);
$componentPage = CComponentEngine::ParseComponentPath(
    $arParams['SEF_FOLDER'],
    $urlTemplates,
    $variables
);

switch ($componentPage) {
    case 'detail':
        $this->arResult['ELEMENT_CODE'] = $variables['ELEMENT_CODE'];
        $this->includeComponentTemplate('news_detail');
        break;
    default:
        $this->arResult['ITEMS'] = $this->getList();
        $this->includeComponentTemplate('news_list');
}
```

## .description.php for complex component

```php
$arComponentDescription = [
    'NAME'    => 'My Complex Component',
    'COMPLEX' => 'Y',   // ← marks it as complex
    'PATH'    => [
        'ID'   => 'myvendor',
        'NAME' => 'My Vendor',
    ],
];
```
