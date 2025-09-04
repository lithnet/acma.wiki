# Remove-AcmaObject
## Description
Removes an object from the ACMA database

## Syntax
```powershell
# Remove object by ID
Remove-AcmaObject -ID <guid> [-ForceDelete <bool>]

# Remove object by pipeline
Remove-AcmaObject -AcmaObject <AcmaPSObject> [-ForceDelete <bool>]
```

## Parameters
### -ID
The object ID of the object to remove

**Type**: Guid  
**Required**: Yes (for ID parameter set)  
**Position**: 0  
**Accept pipeline input**: Yes

### -AcmaObject
The AcmaPSObject to remove

**Type**: AcmaPSObject  
**Required**: Yes (for object parameter set)  
**Position**: 0  
**Accept pipeline input**: Yes

### -ForceDelete
Set to `$true` to permanently delete an object of an object class that is marked as undeletable. This setting has no effect on object classes that are not marked as undeletable.

**Type**: Boolean  
**Required**: No  
**Position**: 1  
**Default**: `$false`

## Return type
This cmdlet does not return any output

## Examples
### Example 1: Remove object by ID
```powershell
Remove-AcmaObject -ID "8f495b8d-799e-4eb1-9edf-dbe07fc01464"
```

### Example 2: Remove object using pipeline
```powershell
Get-AcmaObject -ID "8f495b8d-799e-4eb1-9edf-dbe07fc01464" | Remove-AcmaObject
```

### Example 3: Force delete an undeletable object
```powershell
Remove-AcmaObject -ID "8f495b8d-799e-4eb1-9edf-dbe07fc01464" -ForceDelete $true
```

### Example 4: Remove multiple objects
```powershell
$query = New-AcmaQuery -AttributeName "department" -Operator Equals -Value "Terminated"
Get-AcmaObjects -DBQuery $query | Remove-AcmaObject
```


