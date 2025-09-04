# Transforms

Transforms are data manipulation components within ACMA that take a source value and modify it to produce a new value. They are essential building blocks in the [ACMA declarative language.md](ACMA%20declarative%20language.md) that enable you to process, format, validate, and manipulate data as it flows through your identity management workflows.

## What Are Transforms?
A transform is a function that accepts an input value, applies an operation or logic to it, and returns a modified result. Transforms can:

- **Modify text data**: Convert case, extract substrings, replace patterns, trim whitespace, or format text according to specific rules
- **Process collections**: Extract specific values from multi-valued attributes, count items, filter collections, or convert between single and multi-valued data
- **Handle dates and numbers**: Format dates, perform calculations, convert between time zones, or apply mathematical operations
- **Validate and clean data**: Remove unwanted characters, validate formats like email addresses or phone numbers, or standardize data formats
- **Chain operations**: Multiple transforms can be chained together to perform complex data processing in a single expression

## Transform Engine
ACMA uses the [Lithnet Transforms Engine](https://github.com/lithnet/transform-engine/wiki), which provides dozens of pre-built transforms covering common data manipulation scenarios. This engine is designed for identity management use cases and provides tested transforms that handle edge cases and error conditions.

## Usage in ACMA DL
Transforms are applied using the `>>` operator in declarative expressions, creating a pipeline where data flows from left to right through each transform:

### Basic Transform Application
- `{accountName>>ToLowerCase}` - Takes the account name attribute and converts it to lowercase
- `{firstName>>GetFirstCharacter}` - Extracts just the first character from the first name

### Chained Transforms for Complex Processing
- `{surname>>ToUpper>>GetFirstCharacter}` - First converts surname to uppercase, then gets the first character
- `{multiValuedAttribute>>GetFirstValue>>ToLowerCase}` - Gets the first value from a collection, then converts it to lowercase
- `{displayName>>Trim>>ToLowerCase}` - Trims whitespace, then converts to lowercase

### Complex Expressions with Multiple Sources
- `{firstName>>GetFirstCharacter}{surname>>ToLowerCase}` - Combines first character of first name with lowercase surname

## Common Use Cases

### String Manipulation for Standardization
Ensuring consistent formatting across your identity data by converting case, trimming whitespace, or standardizing punctuation and spacing.

### Multi-Valued Attribute Processing
Extracting specific values from collections, such as getting the primary email address from a list of addresses, or counting group memberships.

### Data Format Validation and Correction
Cleaning up phone numbers, postal codes, or email addresses to ensure they meet organizational standards.

### Building Composite Values
Creating display names, email addresses, or account names by combining and formatting data from multiple source attributes.

### Conditional Data Processing
Using transforms in combination with ACMA's conditional logic to apply different processing based on the source data characteristics.

For detailed information about available transforms, their parameters, and usage examples, consult the [Lithnet Transforms Engine documentation](https://github.com/lithnet/transform-engine/wiki).


