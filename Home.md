![ACMA Logo](images/logo-ex-small.png)
# ACMA
Lithnet ACMA is a codeless rules engine for Microsoft Identity Manager (MIM) and Forefront Identity Manager (FIM). ACMA provides a means for performing powerful rules-based construction of objects and attributes without the need to write custom code.

ACMA is implemented as an extensible management agent (ECMA2.2), built upon a SQL Server database, and comes with a powerful UI-based rules editor and PowerShell extensions.

### Getting started
The following pages will assist you in installing the ACMA components and defining your business rules

- [Installing the software](Installation.md)
- [Configuring your schema](Configure%20schema.md)
- [Configuring the MA](Configuring%20the%20MA.md)
- [Defining business rules](Defining%20rules.md)

### ACMA Demo Lab 
The ACMA lab has been designed to assist with understanding ACMA concepts by demonstrating core functionality of ACMA using some sample business rules and data. A sample rules file and PowerShell scripts are included in the demo.

- [Lab environment definition](Lab%20environment%20definition.md)
- [Setting up the lab environment](Setting%20up%20the%20lab%20environment.md)
- [Evaluating the business rules](Evaluating%20the%20business%20rules.md)

### Reference
The following pages provide detailed reference material on the ACMA database and rules file

- Database Schema

 * [Object Classes](Object%20classes.md)
  * [Shadow Objects](Shadow%20objects.md)
 * [Attributes](Attributes.md)
 * [Attribute Bindings](Attribute%20bindings.md)
  * [Reference back-linking](Reference%20back-linking.md)
 * [Sequences](Sequences.md)
 * [Constants](Constants.md)

- Configuration File

 * [Transforms](Transforms.md)
 * [Pre-Operation Events](Pre-operation%20events.md)
 * [Class Constructors](Class%20constructors.md)
  * [Attribute Constructors](Attribute%20constructors.md)
  * [Rules](Rules.md)
  * [Exit events](Exit%20events.md)

- Extensibility

 * [PowerShell](PowerShell.md)
 * [Extension exit events](Extension%20exit%20events.md)

- Unit Tests
- Concepts

 * [Type Coercion Matrix](Type%20coercion%20model.md)
 * [ACMA Declarative Language](ACMA%20declarative%20language.md)


