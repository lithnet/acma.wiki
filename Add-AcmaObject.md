# Add-AcmaObject
## Description
Adds a new instance of an object class to the ACMA database

## Syntax
```powershell
Add-AcmaObject -ObjectClass <string>
```

## Parameters
### -ObjectClass
The name of the object class to create an instance of

**Type**: String  
**Required**: Yes  
**Position**: 0  
**Accept pipeline input**: Yes

## Return type
The cmdlet returns a reference to the newly created AcmaPSObject

## Examples
### Example 1: Create a new person object
```powershell
$newObject = Add-AcmaObject -ObjectClass "person"
```

### Example 2: Create and set attributes
```powershell
$person = Add-AcmaObject -ObjectClass "person"
$person.firstName = "John"
$person.lastName = "Smith"
Save-AcmaObject $person
```


