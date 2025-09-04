# Connect-AcmaEngine
## Description
The Connect-AcmaEngine cmdlet connects to the ACMA database and must be run before any database operations. The cmdlet is used to specify not only the database to connect to, but what configuration file to use. When changes are made to an object, the constructors in the configuration file are executed on the object.

## Syntax
```powershell
Connect-AcmaEngine -DatabaseName <string> -ServerName <string> [-ConfigFile <string>] [-LogFile <string>] [-LogLevel <LogLevel>]
```

## Parameters
### -DatabaseName
The name of the database to connect to

**Type**: String  
**Required**: Yes  
**Position**: 0

### -ServerName
The name of the SQL server where the database is hosted

**Type**: String  
**Required**: Yes  
**Position**: 1

### -ConfigFile
The full path to the ACMAX configuration file to load into the instance

**Type**: String  
**Required**: No  
**Position**: 2

### -LogFile
The full path to the log file used for the session

**Type**: String  
**Required**: No  
**Position**: 3

### -LogLevel
Specifies the level of detail written to the log file

**Type**: LogLevel  
**Required**: No  
**Position**: 4  
**Default**: Info

**Valid values**:
- None
- Info
- Error  
- Warning
- Debug

## Return type
This cmdlet does not return any output

## Examples
### Example 1: Basic connection
```powershell
Connect-AcmaEngine -DatabaseName "Lithnet.Acma" -ServerName "localhost"
```

### Example 2: Connection with configuration file
```powershell
Connect-AcmaEngine -DatabaseName "Lithnet.Acma" -ServerName "localhost" -ConfigFile "D:\MAData\ACMA\prod.acmax"
```

### Example 3: Connection with logging
```powershell
Connect-AcmaEngine -DatabaseName "Lithnet.Acma" -ServerName "localhost" -ConfigFile "D:\MAData\ACMA\prod.acmax" -LogFile "D:\MAData\ACMA\acma.log" -LogLevel Debug
```

## Notes
- This cmdlet must be run before any other ACMA operations
- The connection remains active for the duration of the PowerShell session
- Use `Disconnect-AcmaEngine` to close the connection


