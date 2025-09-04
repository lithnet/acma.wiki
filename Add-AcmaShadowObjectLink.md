# Add-AcmaShadowObjectLink 
## Description
Creates a new shadow object link in the ACMA database schema. Shadow links establish relationships between parent objects and their automatically managed shadow objects, enabling complex provisioning scenarios like admin accounts, group memberships, and dependent resources.

## Syntax
```powershell
Add-AcmaShadowObjectLink -Name <string> -ShadowObjectClass <string> -ReferenceAttribute <string> -ProvisioningAttribute <string>
```

## Parameters
### Name (String)
The unique identifier for the shadow link
- Required: Yes
- Position: Named
- Pipeline input: No
- Accepts: String (must be unique within the database)

### ShadowObjectClass (String)
The name of the object class for the shadow objects that will be created
- Required: Yes
- Position: Named
- Pipeline input: No
- Accepts: String representing a valid object class name

### ReferenceAttribute (String)
The name of the reference attribute on the parent object that will contain the reference to the shadow object
- Required: Yes
- Position: Named
- Pipeline input: No
- Accepts: String representing a valid reference attribute name

### ProvisioningAttribute (String)
The name of the Boolean attribute on the parent object that controls the creation and deletion of the shadow object
- Required: Yes
- Position: Named
- Pipeline input: No
- Accepts: String representing a valid Boolean attribute name

## Return Type
This cmdlet does not return any objects

## Examples
### Create admin account shadow link
```powershell
Add-AcmaShadowObjectLink -Name "adminAccountLink" -ShadowObjectClass "shadowAdminAccount" -ReferenceAttribute "adminAccount" -ProvisioningAttribute "hasAdminAccount"
```
## Notes
- **Shadow objects** are automatically created/deleted based on the provisioning attribute value
- The **provisioning attribute** acts as a trigger - when set to `$true`, the shadow object is created
- The **reference attribute** stores the relationship to the created shadow object
- Both attributes must exist in the schema before creating the shadow link
- Shadow links enable complex automation scenarios such as:
  - Automatic admin account creation for privileged users
  - Service account provisioning for applications
  - Dynamic group membership management
  - Resource allocation based on user attributes
- Shadow object classes should be properly defined with necessary attributes and constructors


