# Remove-AcmaSchemaBinding
## Description
Removes an attribute binding from an object class

## Syntax
```powershell
Remove-AcmaSchemaBinding -Attribute <string> -ObjectClass <string>
```

## Parameters
### -Attribute
The name of the attribute to unbind

**Type**: String  
**Required**: Yes  
**Position**: 0

### -ObjectClass
The name of the object class to remove the binding from

**Type**: String  
**Required**: Yes  
**Position**: 1

## Return type
This cmdlet does not return any output

## Examples
### Example 1: Remove a simple binding
```powershell
Remove-AcmaSchemaBinding -Attribute "accountName" -ObjectClass "person"
```

### Example 2: Remove multiple bindings
```powershell
@("tempAttribute1", "tempAttribute2") | ForEach-Object {
    Remove-AcmaSchemaBinding -Attribute $_ -ObjectClass "person"
}
```

## Important Warnings
⚠️ **WARNING**: Removing a binding will **delete all values** contained in the attribute on that object class.

This operation:
- Permanently deletes all existing data for this attribute on all objects of the specified class
- Cannot be undone
- Should be used with extreme caution in production environments

## Notes
- Requires an active connection to the ACMA database
- Database cache is cleared after the operation
- Consider exporting objects before removing critical bindings
- Both simple and inherited bindings can be removed with this cmdlet


