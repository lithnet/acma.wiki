# Disconnect-AcmaEngine
## Description
Disconnects from the currently connected ACMA database and clears the configuration. This cmdlet should be used to cleanly close the database connection when finished with ACMA operations.

## Syntax
```powershell
Disconnect-AcmaEngine
```

## Parameters
This cmdlet has no parameters.

## Return type
This cmdlet does not return any output

## Examples
### Example 1: Disconnect from current session
```powershell
Disconnect-AcmaEngine
```

### Example 2: Disconnect and reconnect to different database
```powershell
Disconnect-AcmaEngine
Connect-AcmaEngine -DatabaseName "TestDatabase" -ServerName "localhost" -ConfigFile "D:\MAData\ACMA\test.acmax"
```