# Отправка почты

## Через почтовое событие (правильный способ)

Почтовые события настраиваются в админке: **Настройки → Почтовые события → Типы событий**.

```php
\Bitrix\Main\Mail\Event::send([
    'EVENT_NAME' => 'MY_EVENT_NAME',   // тип события (создать в админке)
    'LID'        => SITE_ID,
    'C_FIELDS'   => [
        'ORDER_ID'   => $orderId,
        'USER_NAME'  => $userName,
        'USER_EMAIL' => $userEmail,
        // поля соответствуют шаблону письма в админке
    ],
]);
```

## Прямая отправка (без шаблона)

```php
\Bitrix\Main\Mail\Mail::send([
    'TO'       => 'user@example.com',
    'FROM'     => 'noreply@site.ru',
    'SUBJECT'  => 'Тема письма',
    'BODY'     => 'Текст письма',
    'CONTENT_TYPE' => 'text/html', // или 'text/plain'
]);
```

## Создание типа почтового события программно

```php
// В DoInstall() модуля
CEventType::Add([
    'LID'        => 's1',
    'EVENT_NAME' => 'MY_EVENT_NAME',
    'NAME'       => 'Моё событие',
    'DESCRIPTION' => '#USER_NAME# — имя пользователя\n#USER_EMAIL# — email',
]);

CEventMessage::Add([
    'ACTIVE'         => 'Y',
    'EVENT_NAME'     => 'MY_EVENT_NAME',
    'LID'            => ['s1'],
    'EMAIL_FROM'     => '#DEFAULT_EMAIL_FROM#',
    'EMAIL_TO'       => '#USER_EMAIL#',
    'SUBJECT'        => 'Уведомление для #USER_NAME#',
    'MESSAGE'        => 'Текст письма с #USER_NAME#',
    'BODY_TYPE'      => 'html',
]);
```
