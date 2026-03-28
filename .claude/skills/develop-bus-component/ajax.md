# AJAX in Components

```php
// component.php — handle AJAX before template
$request = \Bitrix\Main\Application::getInstance()->getContext()->getRequest();

if ($request->isAjaxRequest()) {
    $action = $request->getPost('action');
    header('Content-Type: application/json');

    switch ($action) {
        case 'load_more':
            $page = (int)$request->getPost('page');
            echo json_encode(['success' => true, 'items' => $this->getPage($page)]);
            break;
        default:
            echo json_encode(['success' => false, 'error' => 'Unknown action']);
    }
    die();
}

$this->includeComponentTemplate();
```

```javascript
// templates/.default/script.js
fetch(window.location.href, {
    method: 'POST',
    headers: {'X-Requested-With': 'XMLHttpRequest', 'Content-Type': 'application/x-www-form-urlencoded'},
    body: 'action=load_more&page=2&sessid=' + BX.bitrix_sessid()
})
.then(r => r.json())
.then(data => { /* handle */ });
```
