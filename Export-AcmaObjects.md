# Export-AcmaObjects 
## Description
Exports ACMA objects to an XML file for backup, migration, or analysis purposes. The exported XML can later be imported using `Import-AcmaObjects`.

## Syntax
```powershell
Export-AcmaObjects -FileName <string> -ExportObjects <AcmaObject[]>
Export-AcmaObjects -FileName <string> -InputObject <AcmaObject[]>
```

## Parameters
### FileName (String)
The full path where the XML export file will be created
- Required: Yes
- Position: Named
- Pipeline input: No
- Accepts: String path for the output XML file

### ExportObjects (AcmaObject[])
An array of ACMA objects to export to the XML file
- Required: Yes (when not using pipeline input)
- Position: Named
- Pipeline input: No
- Accepts: Array of AcmaObject instances

### InputObject (AcmaObject[])
Objects received from the pipeline to export
- Required: Yes (when using pipeline)
- Position: Named
- Pipeline input: Yes (ByValue)
- Accepts: AcmaObject instances from pipeline

## Return Type
This cmdlet does not return any objects, but creates an XML file at the specified location

## Examples
### Export specific objects using a query
```powershell
$query = New-AcmaQuery -Attribute "objectClass" -Operator Equals -Value "person"
$objects = Get-AcmaObjects $query
Export-AcmaObjects -FileName "D:\temp\exported objects.xml" -ExportObjects $objects
```

### Export objects using pipeline
```powershell
$query = New-AcmaQuery -Attribute "objectClass" -Operator Equals -Value "person"
Get-AcmaObjects $query | Export-AcmaObjects -FileName "D:\temp\exported objects.xml"
```

### Export all users in a specific department
```powershell
$query = New-AcmaQuery -Attribute "department" -Operator Equals -Value "Finance"
$objects = Get-AcmaObjects $query
Export-AcmaObjects -FileName "D:\backups\finance-users.xml" -ExportObjects $objects
```

## Notes
- The exported XML file contains all object attributes and their values
- Reference attributes are preserved and will be restored during import
- Large exports may take considerable time depending on the number of objects
- Ensure sufficient disk space is available for the export file
- The XML format is compatible with `Import-AcmaObjects` for restoration


