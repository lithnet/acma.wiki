# Add-AcmaSchemaReferenceBackLink
## Description
Creates a new back-link in the ACMA database schema. Back-links automatically maintain relationships between objects.

## Syntax
```powershell
Add-AcmaSchemaReferenceBackLink -SourceObjectClass <string> -SourceAttribute <string> -TargetObjectClass <string> -TargetAttribute <string>
```

## Parameters
### -SourceObjectClass
The name of the object class that is the source of the back-link

**Type**: String  
**Required**: Yes  
**Position**: 0

### -SourceAttribute
The name of the attribute that contains the reference to back-link to

**Type**: String  
**Required**: Yes  
**Position**: 1

### -TargetObjectClass
The name of the object class that is the target of the back-link

**Type**: String  
**Required**: Yes  
**Position**: 2

### -TargetAttribute
The name of the attribute that is the target of the back-link

**Type**: String  
**Required**: Yes  
**Position**: 3

## Return type
This cmdlet does not return any output

## Examples
### Example 1: Create manager-directReports back-link
The following example links the `manager` attribute to the `directReports` attribute on the target. Whenever a person object's `manager` is changed, the `directReports` attribute of the manager will be updated automatically.

```powershell
Add-AcmaSchemaReferenceBackLink -SourceObjectClass "person" -SourceAttribute "manager" -TargetObjectClass "person" -TargetAttribute "directReports"
```

### Example 2: Create group membership back-link
```powershell
Add-AcmaSchemaReferenceBackLink -SourceObjectClass "person" -SourceAttribute "memberOf" -TargetObjectClass "group" -TargetAttribute "members"
```

## Notes
- Both source and target attributes must be reference type attributes
