# Add-AcmaSequence 
## Description
Creates a new sequence in the ACMA database. Sequences generate sequential numeric values and are commonly used for creating unique identifiers, UIDs, employee numbers, and other auto-incrementing values.

## Syntax
```powershell
Add-AcmaSequence -Name <string> -StartValue <int64> -MinValue <int64> -MaxValue <int64> -IncrementBy <int64>
Add-AcmaSequence -Name <string> -StartValue <int64> -IncrementBy <int64>
```

## Parameters
### Name (String)
The unique name for the sequence
- Required: Yes
- Position: Named
- Pipeline input: No
- Accepts: String (must be unique within the database)

### StartValue (Int64)
The initial value that the sequence will start from
- Required: Yes
- Position: Named
- Pipeline input: No
- Accepts: 64-bit integer

### MinValue (Int64)
The minimum value for cycling sequences (optional)
- Required: No (required for cycling sequences)
- Position: Named
- Pipeline input: No
- Accepts: 64-bit integer

### MaxValue (Int64)
The maximum value for cycling sequences (optional)
- Required: No (required for cycling sequences)
- Position: Named
- Pipeline input: No
- Accepts: 64-bit integer

### IncrementBy (Int64)
The increment step for each sequence call
- Required: Yes
- Position: Named
- Pipeline input: No
- Accepts: 64-bit integer (can be positive or negative)

## Return Type
This cmdlet does not return any objects

## Examples
### Create a cycling sequence for home folder distribution
The following example creates a sequence that starts at 1, increments by 1, and reaches a maximum value of 10 before starting back from 1.

```powershell
Add-AcmaSequence -Name "homeFolderGroup" -StartValue 1 -MinValue 1 -MaxValue 10 -IncrementBy 1
```

### Create an unbounded sequence for Unix UIDs
The following example creates a sequence that starts at 20,000 and increments continually by 1.

```powershell
Add-AcmaSequence -Name "unixUid" -StartValue 20000 -IncrementBy 1
```

### Create employee number sequence
```powershell
Add-AcmaSequence -Name "employeeNumber" -StartValue 100001 -IncrementBy 1
```

### Create a descending sequence
```powershell
Add-AcmaSequence -Name "reverseCounter" -StartValue 1000 -IncrementBy -1
```

## Notes
- **Cycling sequences**: When MaxValue is reached, the sequence wraps around to MinValue
- **Unbounded sequences**: Continue incrementing indefinitely (within Int64 limits)
- Sequence names must be unique within the ACMA database
- Choose appropriate start values to avoid conflicts with existing data


