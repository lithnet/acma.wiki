# PowerShell cmdlets
ACMA comes with a set of PowerShell cmdlets that are installed with the UI component. These cmdlets can be used to modify both the ACMA database schema, as well as objects within the database.

The [PowerShell Quick Reference Guide](PowerShell%20quick%20reference%20guide.md) contains the most commonly used commands and example scripts.

## Cmdlet Reference by Category
### Database Management
Core cmdlets for database operations and connections:

- [Connect-AcmaEngine.md](Connect-AcmaEngine.md) - Establish connection to ACMA database
- [Disconnect-AcmaEngine.md](Disconnect-AcmaEngine.md) - Disconnect from ACMA database
- [New-AcmaDatabase.md](New-AcmaDatabase.md) - Create new ACMA database
- [Update-AcmaDatabase.md](Update-AcmaDatabase.md) - Update database schema
- [Invoke-AcmaUnitTests.md](Invoke-AcmaUnitTests.md) - Execute unit tests

### Schema Management
#### Constants
Manage system-wide constants:

- [Add-AcmaConstant.md](Add-AcmaConstant.md) - Create new constants
- [Get-AcmaConstantValue.md](Get-AcmaConstantValue.md) - Retrieve constant values
- [Remove-AcmaConstant.md](Remove-AcmaConstant.md) - Delete constants
- [Set-AcmaConstantValue.md](Set-AcmaConstantValue.md) - Update constant values

#### Attributes
Define and manage object attributes:

- [Add-AcmaSchemaAttribute.md](Add-AcmaSchemaAttribute.md) - Create schema attributes
- [Remove-AcmaSchemaAttribute.md](Remove-AcmaSchemaAttribute.md) - Delete schema attributes
- [Rename-AcmaSchemaAttribute.md](Rename-AcmaSchemaAttribute.md) - Rename attributes
- [Set-AcmaSchemaAttribute.md](Set-AcmaSchemaAttribute.md) - Modify attribute properties

#### Bindings
Control attribute bindings to object classes:

- [Add-AcmaSchemaBinding.md](Add-AcmaSchemaBinding.md) - Bind attributes to object classes
- [Remove-AcmaSchemaBinding.md](Remove-AcmaSchemaBinding.md) - Remove attribute bindings

#### Reference Back-links
Manage bidirectional reference relationships:

- [Add-AcmaSchemaReferenceBackLink.md](Add-AcmaSchemaReferenceBackLink.md) - Create reference back-links
- [Remove-AcmaSchemaReferenceBackLink.md](Remove-AcmaSchemaReferenceBackLink.md) - Remove back-link relationships

#### Sequences
Control unique sequence generators:

- [Add-AcmaSequence.md](Add-AcmaSequence.md) - Create sequences
- [Remove-AcmaSequence.md](Remove-AcmaSequence.md) - Delete sequences
- [Set-AcmaSequence.md](Set-AcmaSequence.md) - Modify sequence properties

#### Shadow Object Links
Manage shadow object relationships:

- [Add-AcmaShadowObjectLink.md](Add-AcmaShadowObjectLink.md) - Create shadow object links
- [Remove-AcmaShadowObjectLink.md](Remove-AcmaShadowObjectLink.md) - Remove shadow links

### Object Operations
#### CRUD Operations
Fundamental object management:

- [Add-AcmaObject.md](Add-AcmaObject.md) - Create objects
- [Remove-AcmaObject.md](Remove-AcmaObject.md) - Delete objects
- [Get-AcmaObject.md](Get-AcmaObject.md) - Retrieve single objects
- [Get-AcmaObjects.md](Get-AcmaObjects.md) - Query multiple objects
- [Save-AcmaObject.md](Save-AcmaObject.md) - Save object changes

#### Query Operations
Database querying and filtering:

- [New-AcmaPresenceQuery.md](New-AcmaPresenceQuery.md) - Create attribute presence queries
- [New-AcmaQuery.md](New-AcmaQuery.md) - Build database queries
- [New-AcmaQueryGroup.md](New-AcmaQueryGroup.md) - Create query groups with logic operators

#### Data Import/Export
Bulk operations for data migration:

- [Export-AcmaObjects.md](Export-AcmaObjects.md) - Export objects to XML
- [Import-AcmaObjects.md](Import-AcmaObjects.md) - Import objects from XML
