# Remove-AcmaSchemaAttribute
## Description
Removes an attribute from the ACMA database schema

## Syntax
```powershell
Remove-AcmaSchemaAttribute -Name <string>
```

## Parameters
### -Name
The name of the attribute to remove

**Type**: String  
**Required**: Yes  
**Position**: 0

## Return type
This cmdlet does not return any output

## Examples
### Example 1: Remove an attribute
```powershell
Remove-AcmaSchemaAttribute -Name "accountName"
```

### Example 2: Remove multiple attributes
```powershell
@("tempAttribute1", "tempAttribute2", "oldAttribute") | ForEach-Object {
    Remove-AcmaSchemaAttribute -Name $_
}
```

## Notes
- Can only be used when there are no active bindings for the attribute
- All object class bindings must be removed before deleting the attribute
- This operation cannot be undone


