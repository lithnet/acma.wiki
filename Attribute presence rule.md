# Attribute Presence Rule
The Attribute Presence Rule is a fundamental building block that determines whether specific attributes exist and contain meaningful values on objects. 

## Purpose and Functionality
Attribute presence rules are crucial for building robust ACMA configurations because they enable:

**Data validation and quality assurance**: You can ensure that required attributes are populated before allowing certain operations to proceed. This prevents incomplete objects from being processed or exported to connected systems.

**Conditional workflows and logic**: Many business processes should only execute when specific data is available. For example, you might only want to create an email address after both first name and surname are provided, or only assign someone to a department-specific group after their organizational unit is set.

**Dependency management and prerequisites**: Complex constructors often depend on other attributes being present first. Presence rules let you verify that prerequisite data exists before attempting to use it in calculations or transformations.

## Rule Evaluation Scope

### Presence vs. Absence Logic
The core functionality of this rule revolves around a simple but powerful concept: determining whether an attribute contains meaningful data or not. However, the rule can be configured to trigger in either scenario:

**Attribute is present**: The rule succeeds when the specified attribute has a meaningful value. This is the most common configuration, used when you want logic to execute only after data has been provided.

**Attribute is absent**: The rule succeeds when the specified attribute is empty. This reverse logic is useful for validation scenarios where you want to ensure certain attributes remain empty, or for triggering cleanup logic when data is removed.

## What Constitutes "Presence"

Understanding exactly when ACMA considers an attribute to be "present" versus "absent" is crucial for building reliable rules. The determination varies by attribute type and follows specific logic:

### Present Conditions
An attribute is considered **present** when it contains meaningful data:

**Single-valued attributes**: The attribute contains any non-null, non-empty value. For string attributes, this means at least one character that isn't whitespace. For numeric attributes, any number including zero. For date attributes, any valid date/time value.

**Multi-valued attributes**: The attribute contains at least one non-null, non-empty value in its collection. Even if some values in the collection are empty, as long as one valid value exists, the attribute is considered present.

**Reference attributes**: The attribute contains one or more valid references to existing objects in the ACMA database. Broken or invalid references don't count toward presence.

**Boolean attributes**: The attribute has been explicitly set to either true or false. Unlike other types, Boolean attributes are only considered present when they have a definitive value, not when they're null or undefined.

### Absent Conditions
An attribute is considered **absent** when it lacks meaningful data:

**No value assigned**: The attribute is completely null or undefined - it has never been assigned any value.

**Empty strings or whitespace**: For string attributes, values that are empty strings ("") or contain only whitespace characters are treated as absent.

**Empty collections**: Multi-valued attributes where all values have been removed or where no values were ever added are considered absent.

**Invalid or broken references**: Reference attributes that point to objects that no longer exist, or that contain malformed reference values, are treated as absent.

## Configuration Parameters

### Basic Settings

#### Evaluation Source
- **Current Object**: Evaluate attributes directly on the current object
- **Referenced Object**: Follow reference attributes to evaluate related objects

#### Target Attribute
- **Attribute selection**: Choose from attributes bound to the target object class
- **Data type support**: Works with all ACMA attribute types
- **Validation scope**: Must exist on the specified object class

