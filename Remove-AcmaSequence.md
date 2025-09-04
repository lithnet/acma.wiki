# Remove-AcmaSequence 
## Description
Removes an existing sequence from the ACMA database. This permanently deletes the sequence and makes it unavailable for use in constructors and business rules.

## Syntax
```powershell
Remove-AcmaSequence -Name <string>
```

## Parameters
### Name (String)
The name of the sequence to remove
- Required: Yes
- Position: Named
- Pipeline input: No
- Accepts: String representing the sequence name

## Return Type
This cmdlet does not return any objects

## Examples
### Remove a sequence
```powershell
Remove-AcmaSequence -Name "homeFolderGroup"
```

