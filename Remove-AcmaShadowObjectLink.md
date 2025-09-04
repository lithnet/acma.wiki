# Remove-AcmaShadowObjectLink 
## Description
Removes an existing shadow object link from the ACMA database schema. This permanently deletes the shadow link configuration and stops automatic management of related shadow objects.

## Syntax
```powershell
Remove-AcmaShadowObjectLink -Name <string>
```

## Parameters
### Name (String)
The unique name of the shadow link to remove
- Required: Yes
- Position: Named
- Pipeline input: No
- Accepts: String representing the shadow link name

## Return Type
This cmdlet does not return any objects

## Examples
### Remove a shadow link
```powershell
Remove-AcmaShadowObjectLink -Name "adminAccountLink"
```

