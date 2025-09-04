# Set-AcmaConstantValue
## Description
Updates the value of an existing constant in the ACMA database. This cmdlet modifies global configuration values that are referenced throughout the ACMA system.

## Syntax
```powershell
Set-AcmaConstantValue -Name <string> -Value <object>
```

## Parameters
### Name (String)
The name of the existing constant to update
- Required: Yes
- Position: Named
- Pipeline input: No
- Accepts: String representing the constant name

### Value (Object)
The new value to assign to the constant
- Required: Yes
- Position: Named
- Pipeline input: No
- Accepts: String, Integer, Boolean, or other supported types

## Return Type
This cmdlet does not return any objects

## Examples
### Update a mail domain constant
```powershell
Set-AcmaConstantValue -Name "mailSuffix" -Value "@newdomain.com"
```

### Update multiple constants in sequence
```powershell
Set-AcmaConstantValue -Name "domain" -Value "newcorp.com"
Set-AcmaConstantValue -Name "ouPath" -Value "OU=Users,DC=newcorp,DC=com"
Set-AcmaConstantValue -Name "mailSuffix" -Value "@newcorp.com"
```


