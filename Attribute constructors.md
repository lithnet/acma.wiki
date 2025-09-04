# Attribute Constructors
Attribute constructors are used within ACMA to create, update, and delete attribute values during the export process from MIM. They are essential components of [class constructors](Class%20constructors.md) that execute in sequential order.

## Execution Conditions
Each constructor can have one or more [rules](Rules.md) that determine if it should execute or not. 

### Conditional Logic
- **Met conditions**: Constructor executes when all conditions are satisfied
- **Unmet conditions**: Constructor is skipped when conditions fail
- **Unconditional execution**: Constructors without rules execute every time

### Important Considerations
- **Careful planning required**: Unconditional constructors may modify attribute values unintentionally
- **Group-level protection**: Execution conditions on [constructor groups](Constructor%20groups.md) may provide sufficient control
- **Testing essential**: Thorough testing of constructors, groups, and execution conditions is critical

## Constructor Types 
ACMA provides 5 types of attribute constructors:

| Constructor Type | Purpose | Use Cases |
|------------------|---------|-----------|
| [Declarative value constructor](Declarative%20value%20constructor.md) | Builds values using declarative syntax | Display names, email addresses, concatenated values |
| [Unique value constructor](Unique%20value%20constructor.md) | Generates unique values with conflict resolution | Unique usernames, email addresses, account names |
| [Attribute Delete Constructor](Attribute%20delete%20constructor.md) | Removes attributes from objects | Cleanup operations, conditional attribute removal |
| [Reference lookup constructor](Reference%20lookup%20constructor.md) | Retrieves values from referenced objects | Manager info, department details, hierarchical data |
| [Sequence Allocator Constructor](Sequence%20allocator%20constructor.md) | Allocates sequential values | Employee numbers, incremental IDs, unique identifiers |

## Constructor Groups
Attribute constructors can be organized into [constructor groups](Constructor%20groups.md) for better management and conditional execution.

### Group Benefits
- **Shared execution conditions**: Apply conditions to multiple constructors at once
- **Logical organization**: Group related constructors together
- **Simplified management**: Easier to enable/disable sets of constructors
- **Hierarchical control**: Group conditions must pass before individual constructor conditions are evaluated

### Best Practices
- Group constructors by functional area (e.g., "Email Configuration", "Security Attributes")
- Use group conditions for broad business rules
- Use individual constructor conditions for specific logic
- Test group and constructor interactions thoroughly 

