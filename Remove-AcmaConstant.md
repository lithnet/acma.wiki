# Remove-AcmaConstant
## Description
Removes an existing constant from the ACMA database. This permanently deletes the constant and makes it unavailable for use in business rules and constructors.

## Syntax
```powershell
Remove-AcmaConstant -Name <string> 
```

## Parameters
### Name (String)
The name of the constant to remove
- Required: Yes
- Position: Named
- Pipeline input: No
- Accepts: String representing the constant name

## Return Type
This cmdlet does not return any objects

## Examples
### Remove a constant
```powershell
Remove-AcmaConstant -Name "mailSuffix"
```

### Force removal without warnings
```powershell
Remove-AcmaConstant -Name "obsoleteConstant" 
```

### Remove multiple constants
```powershell
@("oldConstant1", "oldConstant2", "tempConstant") | ForEach-Object {
    Remove-AcmaConstant -Name $_
}
```

## Notes
- **Warning**: Removing a constant that is referenced in business rules or constructors may cause those rules to fail
- Always verify that the constant is not in use before removal
- There is no built-in undo functionality - once removed, the constant must be recreated with `Add-AcmaConstant`


