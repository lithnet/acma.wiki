# Internal Exit Events
Internal exit events enable one ACMA object to send events to other objects within the database, creating powerful cascading workflows and inter-object communication. These events execute after an object's export processing completes, allowing the final object state to trigger actions on related objects.

## Purpose and Functionality
Internal exit events serve as the foundation for complex business workflows by:
- **Triggering cascading updates**: Changes to one object automatically update related objects
- **Maintaining data consistency**: Ensure referential integrity across object relationships  
- **Implementing notifications**: Inform relevant objects about state changes
- **Enabling complex workflows**: Chain multiple operations across different object types

## Event Execution Flow
1. **Object export completes**: All attribute constructors finish processing
2. **Event condition evaluation**: [Execution conditions](Rules.md) are tested against final object state
3. **Recipient identification**: Target objects are identified via references or queries
4. **Event delivery**: Named events are sent to recipient objects
5. **Event processing**: Recipients process events through [event rules](Event%20rule.md)

## Configuration Parameters

### Basic Event Settings

#### Event Name
- **Purpose**: Unique identifier used by [Event rule.mds](Event%20rule.md) to trigger actions
- **Scope**: Must be unique across the ACMA configuration
- **Format**: Descriptive names like `UserDepartmentChanged` or `ManagerAssigned`
- **Best practice**: Use consistent naming conventions for easier management

#### Event Status
- **Enabled**: Event will be evaluated and sent when conditions are met
- **Disabled**: Event is completely bypassed (useful for testing and maintenance)
- **Use cases**: Temporary disabling during maintenance, phased rollouts, troubleshooting

### Recipient Configuration

#### Referenced Recipients
Send events to objects directly referenced by the triggering object:

**Configuration**:
- **Reference attributes**: Select attributes containing target object references
- **Multiple recipients**: Support for multi-valued reference attributes
**Example Scenarios**:
```
Manager notification:
- Reference attribute: manager
- Event: "DirectReportUpdated"
- Use case: Notify manager when employee details change

Department updates:
- Reference attribute: orgUnit  
- Event: "MemberUpdated"
- Use case: Update department statistics when membership changes

Peer notifications:
- Reference attribute: teammates
- Event: "TeamMemberModified"  
- Use case: Notify team members of colleague changes
```

#### Recipient Queries
Use [database queries](Database%20query.md) to find recipients that aren't directly referenced:

**Configuration**:
- **Query structure**: Standard ACMA database query format
- **Dynamic criteria**: Use triggering object attributes in query conditions
- **Flexible targeting**: Find recipients based on complex business logic

**Example Scenarios**:
```
Department-wide notifications:
Query: Find all objects where orgUnit.displayName = {orgUnit.displayName}
Event: "DepartmentUpdate"

Location-based updates:
Query: Find all objects where location = {location} AND status = "Active"
Event: "LocationUpdate"  
```
