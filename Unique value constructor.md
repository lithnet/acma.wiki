# Unique Value Constructor
The unique value constructor is similar to the [Declarative value constructor.md](Declarative%20value%20constructor.md) in that it provides the capability to declare attribute values, but also provides a mechanism to ensure they are unique across the ACMA database.

The constructor allows the user to define 'friendly' declarations that will be used to try and generate a unique value, before falling back to a value that includes a number that will be used to force uniqueness.

Only single-valued attributes are supported by this constructor.

## Parameters

### Constructor ID
All constructors must have an ID that is unique across the configuration set. This includes across different class constructors. Any string value can be used using the characters A-Z, 0-9, and -.

### Disable Constructor
This setting allows you to temporarily disable the constructor. Disabled constructors' execution conditions are never evaluated and the constructor never runs.

### Description
This field provides an opportunity to document what your constructor does. It is a free text field that can contain as much or as little information as you like.

### Target Attribute
The attribute that the constructor will modify the value on.

### Modification Type
This constructor always replaces the existing values on the attribute with the declared values.

### Ordered List of Declarations to Try
The constructor provides an opportunity to try a series of declarations to try and make the value unique using standard [ACMA declarative language.md](ACMA%20declarative%20language.md) syntax. A common example might be to try and build an email address using the middle name if the first name and surname combination is already taken. This parameter is optional.

```
{firstName}.{surname}@domain.com
{firstName}.{middleName}.{surname}@domain.com
```

### Unique Fall-back Value
If the ordered list of declarations did not result in a unique value, then the fall-back value (which is mandatory) will be used. This parameter must include either `%o%` or `%n%` within the declaration. This variable will be substituted by a number which will increment until a unique value is created.

| Variable | Description |
|----------|-------------|
| **%n%** | The constructor will always substitute a number in the declaration, starting from 1, regardless of the fact that the declaration may not need it to be unique |
| **%o%** | The constructor will only add a number in the declaration if the declaration needs it to be unique |

#### Optional Numbering (%o%) Example
From the email address example below, you may use `%o%` in the declaration:

```
{firstName}.{surname}%o%@domain.com
```

This will add a number to the end of the name part of the email address, only if the expanded value of `{firstName}.{surname}@domain.com` already exists in the database.

#### Required Numbering (%n%) Example
The `%n%` declaration is useful when you always want a number added to the value. This is commonly used for usernames with a defined naming convention:

```
{firstName>>GetFirstLetter}{surname>>GetFirst3Letters}%n%
```

This example (provided the two transforms indicated exist) will create a username with the first letter of the firstname, the first 3 letters of the surname, and a number. The number will start from '1' for the first user, and get incremented each time a username with the same prefix is generated.

### Declarations
While elements of the declarations can contain [Transforms.md](Transforms.md), you can optionally specify a transform chain to apply to the expanded declaration before it is added to the attribute.

### Uniqueness Attributes
The UVC requires you to specify what attributes should be searched when testing to see if the generated value is unique. The generated attribute must be unique across all the specified attributes. It is important to note that the uniqueness is validated against all objects in the database. You cannot limit the scope of the search to a specific object class.

A common use case for using multiple search attributes is validating generated email addresses against both a primary email address attribute, as well as a alternate or alias attribute.

The search attribute can be any combination of single-valued or multivalued attributes.

Indexing is an important consideration for your search attributes. Each uniqueness query performed by the constructor requires a database search. Without appropriately indexed attributes, export performance may suffer.

Note that the constructor's target attribute is not automatically considered for uniqueness. It must be added into the list manually if required.

## Common Use Cases

### Email Address Generation
```
Ordered Declarations:
1. {firstName}.{sn}@%mailDomain%
2. {firstName}.{middleName}.{sn}@%mailDomain%

Fallback Value: {firstName}.{sn}%o%@%mailDomain%
Uniqueness Attributes: mail, proxyAddresses
```

### Username Generation
```
Fallback Value: {firstName>>GetFirstLetter}{sn>>GetFirst3Letters}%n%
Uniqueness Attributes: sAMAccountName, userPrincipalName
```

### Employee ID Generation
```
Fallback Value: EMP%n%
Uniqueness Attributes: employeeNumber
```
