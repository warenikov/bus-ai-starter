---
name: implement-bus-features
description: Implement common 1C-Bitrix tasks — iblock CRUD, sections, users, caching, mail, files, HLBlock. Use when implementing business logic on a Bitrix site.
---

# Implement БУС Features

## Quick reference by task

| Task | Details |
|------|---------|
| Get/create/update iblock elements | [Инфоблоки: элементы](./iblocks.md) |
| Work with sections | [Инфоблоки: разделы](./iblocks.md#разделы) |
| User CRUD, groups, auth | [Пользователи](./users.md) |
| Cache data, invalidate by tag | [Кэширование](./cache.md) |
| Send email via mail event | [Почта](./mail.md) |
| Work with uploaded files, resize | [Файлы](./files.md) |
| HighloadBlock (HLBlock) | [HLBlock](./hlblock.md) |

## Key rules

```php
// Always before using any module
\Bitrix\Main\Loader::includeModule('iblock');

// Always escape HTML output
echo htmlspecialchars($value, ENT_QUOTES, 'UTF-8');

// Redirect
LocalRedirect('/new-url/');

// Use D7 ORM over direct SQL — see instructions/bitrix/orm.md
// Register event handlers in local/php_interface/init.php — see instructions/bitrix/events.md
```

## Most common pattern: iblock list

```php
\Bitrix\Main\Loader::includeModule('iblock');

$rsElements = CIBlockElement::GetList(
    ['SORT' => 'ASC'],
    ['IBLOCK_ID' => $iblockId, 'ACTIVE' => 'Y'],
    false,
    ['nPageSize' => 20],
    ['ID', 'NAME', 'CODE', 'PREVIEW_TEXT', 'PREVIEW_PICTURE', 'DETAIL_PAGE_URL']
);
while ($arElement = $rsElements->GetNext()) {
    // $arElement['NAME'], $arElement['PREVIEW_TEXT']
}
```
