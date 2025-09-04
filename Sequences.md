# Sequences
Sequences are an SQL Server feature that allows you to define an automatically incrementing number. Once a number is issued, SQL Server automatically increments to the next number in the sequence.

ACMA provides the ability to define these sequences directly in the editor.

## Sequence Settings

| Setting | Description |
|---------|-------------|
| **Name** | The name of the sequence, which is used in value declarations |
| **Start value** | The number to start the sequence from |
| **Increment by** | The number to increment by each time the sequence is called |
| **Min value** | The minimum value that can be issued (for cycling sequences) |
| **Max value** | The maximum value that can be issued (for cycling sequences) |
| **Cycle** | Indicates if the sequence should start again from the minimum value whenever the maximum value is reached |

## Using sequences
Sequences are used in [ACMA declarative language](ACMA%20declarative%20language.md) using the `%sequenceName%` notation.

**Examples:**
- `%unixUid%` - Gets the next value from the unixUid sequence
- `%employeeNumber%` - Gets the next employee number

## Sequence Types

### Linear Sequences (Unbounded)
- Start at a specific value and increment indefinitely
- No maximum limit (within SQL Server constraints)
- Example: Unix UID numbers starting at 20,000

### Cycling Sequences (Bounded)
- Have both minimum and maximum values
- Return to minimum value after reaching maximum
- Example: Home folder group assignment (1-5, then back to 1)

## Examples

### Unix UID Assignment
Sequences can be used to assign things like Unix UID numbers, perhaps starting at 20,000 and incrementing for each assigned value:
```
Name: unixUid
Start value: 20000
Increment by: 1
```

### Load Balancing Assignment
Cycled sequences can be used to stripe users across a set of home folder groups. By setting a minimum value of 1 and a maximum of 5, each user would be assigned a value of 1-5. The sequence returns back to the start after issuing the 5th value:
```
Name: homeFolderGroup
Start value: 1
Min value: 1
Max value: 5
Increment by: 1
Cycle: Yes
```

## Important Notes
- Sequence names must be unique
- Cannot be the same name as any [Built-in variables](Built-in%20variables.md) or [Constants](Constants.md)

