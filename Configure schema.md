# Configure Schema
The ACMA schema is maintained in the ACMA database, and must be configured before you set up the MA. The ACMA schema is very similar to the MIM schema, consisting of [object classes](Object%20classes.md), [attributes](Attributes.md), and [attribute bindings](Attribute%20bindings.md). ACMA supports the same attribute types as MIM, with the addition of a native `DateTime` attribute type, which imports and exports dates in the FIM service date format (ISO8601), but allows you to perform date comparisons and manipulations within ACMA itself.

The schema is modified using the [ACMA Editor](ACMA%20editor.md) or the [PowerShell](PowerShell.md) cmdlets.nfigure the Schema
The ACMA schema is maintained in the ACMA database, and must be configured before you set up the MA. The ACMA schema is very similar to the MIM schema, consisting of [Object classes](Object%20classes.md), [Attributes](Attributes.md), and [Attribute bindings](Attribute%20bindings.md). ACMA supports the same attribute types as MIM, with the addition of a native `DateTime` attribute type, which imports and exports dates in the FIM service date format (ISO8601), but allows you to perform date comparisons and manipulations within ACMA itself.

The schema is modified using the [ACMA editor](ACMA%20editor.md) or the [PowerShell](PowerShell.md) cmdlets. 

The following pages detail what the elements of the ACMA schema are, and how they are configured.

- **[Object Classes](Object%20classes.md)**
  - [Shadow Objects](Shadow%20objects.md)
- **[Attributes](Attributes.md)**
- **[Attribute Bindings](Attribute%20bindings.md)**
  - [Reference back-linking](Reference%20back-linking.md)
- **[Sequences](Sequences.md)**
- **[Constants](Constants.md)**

Once you have defined the schema, you can move on to [configuring the MA](Configuring%20the%20MA.md).

