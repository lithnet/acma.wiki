# New-AcmaDatabase
## Description
Creates a new, empty ACMA database on the specified server. You must have sysadmin rights on the SQL server in order to create a new database.

## Syntax
```powershell
New-AcmaDatabase -DatabaseName <string> -ServerName <string>
```

## Parameters
### -DatabaseName
The name of the database to create

**Type**: String  
**Required**: Yes  
**Position**: 0

### -ServerName
The name of the SQL server where the database is to be created

**Type**: String  
**Required**: Yes  
**Position**: 1

## Return type
This cmdlet does not return any output

## Examples
### Example 1: Create database on local server
```powershell
New-AcmaDatabase -DatabaseName "Lithnet.Acma" -ServerName "localhost"
```

### Example 2: Create database on remote server
```powershell
New-AcmaDatabase -DatabaseName "AcmaProduction" -ServerName "sql-server-01.domain.com"
```

## Notes
- Requires sysadmin rights on the SQL Server instance
- Creates an empty database with the ACMA schema
- The database can then be used with `Connect-AcmaEngine`


