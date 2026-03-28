# Работа с файлами и изображениями

## CFile — основные операции

```php
// Путь к файлу по ID
$src = CFile::GetPath(123); // /upload/iblock/abc/file.jpg

// Данные файла
$arFile = CFile::GetFileArray(123);
// $arFile['SRC'], $arFile['WIDTH'], $arFile['HEIGHT'], $arFile['FILE_NAME'], $arFile['SIZE']

// Resize изображения (с кэшированием)
$resized = CFile::ResizeImageGet(
    123,
    ['width' => 800, 'height' => 600],
    BX_RESIZE_IMAGE_PROPORTIONAL, // или BX_RESIZE_IMAGE_EXACT
    true // кэшировать
);
// $resized['src'], $resized['width'], $resized['height']

// Удалить файл
CFile::Delete(123);
```

## Сохранить загруженный файл

```php
// $_FILES['my_file'] — файл из формы
$fileId = CFile::SaveFile($_FILES['my_file'], 'my_module');

// Из массива
$fileId = CFile::SaveFile([
    'name'     => 'file.jpg',
    'type'     => 'image/jpeg',
    'tmp_name' => '/tmp/upload.jpg',
    'size'     => filesize('/tmp/upload.jpg'),
    'error'    => 0,
], 'my_module');
```

## D7: IO — работа с файловой системой

```php
use Bitrix\Main\IO;

$file = new IO\File($_SERVER['DOCUMENT_ROOT'] . '/local/my_file.txt');
$file->putContents('content');
$content = $file->getContents();
$file->isExists(); // bool
$file->delete();

$dir = new IO\Directory($_SERVER['DOCUMENT_ROOT'] . '/local/my_dir');
$dir->create();
$dir->isExists();
```

## Константы resize

| Константа | Поведение |
|-----------|-----------|
| `BX_RESIZE_IMAGE_PROPORTIONAL` | Пропорционально, вписать в размер |
| `BX_RESIZE_IMAGE_EXACT` | Точный размер (обрезка) |
| `BX_RESIZE_IMAGE_PROPORTIONAL_ALT` | Пропорционально по наименьшей стороне |
