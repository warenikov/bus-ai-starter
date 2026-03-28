# Admin Options Page (options.php)

```php
<?php
use Bitrix\Main\Config\Option;
use Bitrix\Main\Application;

$moduleId = 'myvendor.mymodule';
$request  = Application::getInstance()->getContext()->getRequest();

if ($request->isPost() && check_bitrix_sessid()) {
    Option::set($moduleId, 'api_key', $request->getPost('api_key'));
    Option::set($moduleId, 'enabled', $request->getPost('enabled') ? 'Y' : 'N');
    LocalRedirect($APPLICATION->GetCurPage() . '?mid=' . $moduleId . '&lang=' . LANG . '&saved=Y');
}

$apiKey  = Option::get($moduleId, 'api_key', '');
$enabled = Option::get($moduleId, 'enabled', 'N');
?>
<form method="post">
    <?= bitrix_sessid_post() ?>
    <input type="hidden" name="lang" value="<?= LANG ?>">
    <input type="hidden" name="mid" value="<?= htmlspecialchars($moduleId) ?>">

    <table class="adm-detail-content-table edit-table">
        <tr>
            <td width="40%">API ключ:</td>
            <td><input type="text" name="api_key" value="<?= htmlspecialchars($apiKey) ?>" size="50"></td>
        </tr>
        <tr>
            <td>Включён:</td>
            <td><input type="checkbox" name="enabled" value="Y" <?= $enabled === 'Y' ? 'checked' : '' ?>></td>
        </tr>
    </table>
    <input type="submit" value="Сохранить" class="adm-btn-save">
</form>
```

Module appears in admin at: **Настройки → Настройки продукта → Модули**
