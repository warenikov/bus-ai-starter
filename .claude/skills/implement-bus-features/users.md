# Пользователи

## $USER — текущий пользователь

```php
global $USER;

$USER->IsAuthorized();   // bool
$USER->IsAdmin();        // bool
$USER->IsInGroup(2);     // bool
$USER->GetID();
$USER->GetLogin();
$USER->GetEmail();
$USER->GetFullName();    // 'Имя Фамилия'
$USER->GetFirstName();
$USER->GetLastName();

$USER->Login('login', 'password', 'Y'); // 'Y' = remember me
$USER->Logout();
```

## CUser — работа с пользователями

### Найти пользователей
```php
$rsUsers = CUser::GetList(
    ($by = 'last_name'), ($order = 'asc'),
    ['ACTIVE' => 'Y', 'GROUP_ID' => [2]],
    ['FIELDS' => ['ID', 'LOGIN', 'NAME', 'LAST_NAME', 'EMAIL']]
);
while ($arUser = $rsUsers->Fetch()) { ... }
```

### Создать пользователя
```php
$oUser = new CUser;
$userId = $oUser->Add([
    'LOGIN'            => 'user123',
    'PASSWORD'         => 'password',
    'CONFIRM_PASSWORD' => 'password',
    'EMAIL'            => 'user@example.com',
    'NAME'             => 'Иван',
    'LAST_NAME'        => 'Иванов',
    'ACTIVE'           => 'Y',
    'GROUP_ID'         => [2],
]);
if (!$userId) {
    $error = $oUser->LAST_ERROR;
}
```

### Обновить пользователя
```php
$oUser = new CUser;
$oUser->Update($userId, ['NAME' => 'Новое имя', 'ACTIVE' => 'Y']);

// Изменить группы
CUser::SetUserGroup($userId, [2, 3]);
```

## D7: UserTable

```php
// Найти одного
$user = \Bitrix\Main\UserTable::getRow([
    'filter' => ['=EMAIL' => 'user@example.com'],
    'select' => ['ID', 'LOGIN', 'NAME', 'LAST_NAME', 'ACTIVE'],
]);

// Список
$result = \Bitrix\Main\UserTable::getList([
    'filter' => ['=ACTIVE' => 'Y'],
    'select' => ['ID', 'LOGIN', 'EMAIL'],
    'order'  => ['ID' => 'DESC'],
    'limit'  => 50,
]);
while ($user = $result->fetch()) { ... }
```

## Авторизация программно

```php
global $USER;
$loginResult = $USER->Login('login', 'password');
if ($loginResult !== true) {
    // $loginResult — строка с ошибкой
}
```
