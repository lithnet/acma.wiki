# Remove-AcmaSchemaReferenceBackLink
## Description
Removes a back-link from the ACMA database schema

## Syntax
```powershell
Remove-AcmaSchemaReferenceBackLink -SourceObjectClass <string> -SourceAttribute <string> -TargetObjectClass <string> -TargetAttribute <string>
```

## Parameters
### -SourceObjectClass
The name of the object class that is the source of the back-link

**Type**: String  
**Required**: Yes  
**Position**: 0

### -SourceAttribute
The name of the reference attribute that contains the target of the back-link

**Type**: String  
**Required**: Yes  
**Position**: 1

### -TargetObjectClass
The name of the object class that is the target of the back-link

**Type**: String  
**Required**: Yes  
**Position**: 2

### -TargetAttribute
The name of the reference attribute that is the target of the back-link

**Type**: String  
**Required**: Yes  
**Position**: 3

## Return type
This cmdlet does not return any output

## Examples
### Example 1: Remove manager-directReports back-link
```powershell
Remove-AcmaSchemaReferenceBackLink -SourceObjectClass "person" -SourceAttribute "manager" -TargetObjectClass "person" -TargetAttribute "directReports"
```

### Example 2: Remove group membership back-link
```powershell
Remove-AcmaSchemaReferenceBackLink -SourceObjectClass "person" -SourceAttribute "memberOf" -TargetObjectClass "group" -TargetAttribute "members"
```

