# Set-AcmaSequence 
## Description
Modifies the configuration of an existing sequence in the ACMA database. This allows you to change the current value, increment step, and cycling behavior of sequences.

## Syntax
```powershell
Set-AcmaSequence -Name <string> -StartValue <int64> -MinValue <int64> -MaxValue <int64> -IncrementBy <int64>
Set-AcmaSequence -Name <string> -StartValue <int64> -IncrementBy <int64>
```

## Parameters
### Name (String)
The name of the existing sequence to modify
- Required: Yes
- Position: Named
- Pipeline input: No
- Accepts: String representing the sequence name

### StartValue (Int64)
The new current value for the sequence (next value to be returned)
- Required: Yes
- Position: Named
- Pipeline input: No
- Accepts: 64-bit integer

### MinValue (Int64)
The new minimum value for cycling sequences (optional)
- Required: No (required for cycling sequences)
- Position: Named
- Pipeline input: No
- Accepts: 64-bit integer

### MaxValue (Int64)
The new maximum value for cycling sequences (optional)
- Required: No (required for cycling sequences)
- Position: Named
- Pipeline input: No
- Accepts: 64-bit integer

### IncrementBy (Int64)
The new increment step for each sequence call
- Required: Yes
- Position: Named
- Pipeline input: No
- Accepts: 64-bit integer (can be positive or negative)

## Return Type
This cmdlet does not return any objects

## Examples
### Modify cycling sequence range
```powershell
Set-AcmaSequence -Name "homeFolderGroup" -StartValue 5 -MinValue 1 -MaxValue 50 -IncrementBy 1
```

### Reset sequence to a new starting point
```powershell
Set-AcmaSequence -Name "unixUid" -StartValue 40000 -IncrementBy 1
```

### Change increment value for existing sequence
```powershell
Set-AcmaSequence -Name "employeeNumber" -StartValue 200000 -IncrementBy 2
```

### Convert cycling sequence to unbounded
```powershell
Set-AcmaSequence -Name "convertedSequence" -StartValue 1000 -IncrementBy 1
```

## Notes
- **Important**: The StartValue becomes the next value that will be returned by the sequence
- Modifying sequences that are actively in use may cause value gaps or overlaps
- Consider the impact on existing objects that may already use values from this sequence
