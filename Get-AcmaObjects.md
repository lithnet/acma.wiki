# Get-AcmaObjects
## Description
Gets the specified objects from the ACMA database

## Syntax
```powershell
# Get objects by query
Get-AcmaObjects -DBQuery <DBQueryObject>

# Get objects by IDs
Get-AcmaObjects -IDs <guid[]>

# Get all objects (when no parameters specified)
Get-AcmaObjects
```

## Parameters
### -DBQuery
A DBQuery object created using the `New-AcmaPresenceQuery`, `New-AcmaQuery`, or `New-AcmaQueryGroup` cmdlets

**Type**: DBQueryObject  
**Required**: No  
**Accept pipeline input**: Yes

### -IDs
An array of object IDs to retrieve

**Type**: Guid[]  
**Required**: No  
**Accept pipeline input**: Yes

## Return type
The cmdlet returns a collection of AcmaPSObjects

## Examples
### Example 1: Get objects by IDs
```powershell
$ids = @("e88035d4-0d45-4f2a-8cb1-d71aa55a7187", "8f495b8d-799e-4eb1-9edf-dbe07fc01464")
$objects = Get-AcmaObjects -IDs $ids
```

### Example 2: Get objects by query
```powershell
$query = New-AcmaQuery -AttributeName "objectClass" -Operator Equals -Value "person"
$objects = Get-AcmaObjects -DBQuery $query
```

### Example 3: Get objects using pipeline
```powershell
New-AcmaQuery -AttributeName "department" -Operator Equals -Value "IT" | Get-AcmaObjects
```

### Example 4: Get all objects
```powershell
$allObjects = Get-AcmaObjects
```


