# DataManager — ORM Table Class

```php
// lib/MyEntityTable.php
namespace MyVendor\MyModule;

use Bitrix\Main\ORM\Data\DataManager;
use Bitrix\Main\ORM\Fields;

class MyEntityTable extends DataManager
{
    public static function getTableName(): string
    {
        return 'myvendor_mymodule_entity';
    }

    public static function getMap(): array
    {
        return [
            new Fields\IntegerField('ID', ['primary' => true, 'autocomplete' => true]),
            new Fields\StringField('NAME', ['required' => true]),
            new Fields\BooleanField('ACTIVE', ['values' => ['N', 'Y'], 'default' => 'Y']),
            new Fields\IntegerField('SORT', ['default' => 100]),
            new Fields\DatetimeField('CREATED_AT'),
            // Relation
            new Fields\Relations\Reference(
                'AUTHOR',
                \Bitrix\Main\UserTable::class,
                \Bitrix\Main\ORM\Query\Join::on('this.AUTHOR_ID', 'ref.ID')
            ),
        ];
    }
}
```

```sql
-- install/db/mysql/install.sql
CREATE TABLE IF NOT EXISTS `myvendor_mymodule_entity` (
    `ID`         INT(11)      NOT NULL AUTO_INCREMENT,
    `NAME`       VARCHAR(255) NOT NULL DEFAULT '',
    `ACTIVE`     CHAR(1)      NOT NULL DEFAULT 'Y',
    `SORT`       INT(11)      NOT NULL DEFAULT 100,
    `CREATED_AT` DATETIME     NOT NULL,
    PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
```

```sql
-- install/db/mysql/uninstall.sql
DROP TABLE IF EXISTS `myvendor_mymodule_entity`;
```

Full ORM docs: `instructions/bitrix/orm.md`
