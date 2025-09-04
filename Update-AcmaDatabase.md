# Update-AcmaDatabase
## Description
Updates an ACMA database on the specified server to the latest version. You must have db_owner rights on the database to perform the update.

## Syntax
```powershell
Update-AcmaDatabase -DatabaseName <string> -ServerName <string>
```

## Parameters
### -DatabaseName
The name of the database to update

**Type**: String  
**Required**: Yes  
**Position**: 0

### -ServerName
The name of the SQL server where the database is hosted

**Type**: String  
**Required**: Yes  
**Position**: 1

## Return type
This cmdlet does not return any output

## Examples
### Example 1: Update database with prompts
```powershell
Update-AcmaDatabase -DatabaseName "Lithnet.Acma" -ServerName "localhost"
```

## Notes
While the MA installer will update the last installed database when run, other ACMA databases on the server do not get automatically updated. For example, is using the MA as an SQL data source, or having a separate unit test DB. This cmdlet allows you to manually update these databases.

