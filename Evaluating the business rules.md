# Evaluating the Business Rules
After completing the [lab setup process](Setting%20up%20the%20lab%20environment.md), you can perform the following validation tests to ensure all business rules are functioning correctly. These tests demonstrate ACMA's automation capabilities across different scenarios.

## Prerequisites
- Complete lab environment setup
- Sample data objects created
- PowerShell session with ACMA connection active

## Business Rule Validation Tests

### Rule 1: First Name + Surname Account Generation
**Rule**: If a user has a first name and surname, generate accountName in format `FNNNxxxx`
- `F` = First letter of first name
- `NNN` = First three letters of surname  
- `xxxx` = Unique number

**Test Command:**
```powershell
$person1.accountName
```

**Expected Result:**
```
JSmi0001
```
*John Smith → J + Smi + 0001*

---

### Rule 2: Surname-Only Account Generation  
**Rule**: If user has only surname, generate accountName in format `NNNNxxxx`
- `NNNN` = First four letters of surname
- `xxxx` = Unique number

**Test Command:**
```powershell
$person4.accountName
```

**Expected Result:**
```
Stew0001
```
*Stewart → Stew + 0001*

---

### Rule 3: Sequential Unix UID Assignment
**Rule**: All users receive unique Unix UID starting from 20000, incrementing by 1

**Test Command:**
```powershell
Write-Host "Person 1 UID: $($person1.unixUid)"
Write-Host "Person 2 UID: $($person2.unixUid)" 
Write-Host "Person 3 UID: $($person3.unixUid)"
Write-Host "Person 4 UID: $($person4.unixUid)"
Write-Host "Person 5 UID: $($person5.unixUid)"
```

**Expected Result:**
```
Person 1 UID: 20000
Person 2 UID: 20001
Person 3 UID: 20002
Person 4 UID: 20003
Person 5 UID: 20004
```

---

### Rule 4: Standard Email Format Generation
**Rule**: Generate email as `firstname.surname@acma-demo.com` or `surname@acma-demo.com` if no first name

**Test Command:**
```powershell
Write-Host "John Smith email: $($person1.mail)"
Write-Host "Stewart email: $($person4.mail)"
```

**Expected Result:**
```
John Smith email: John.Smith@acma-demo.com
Stewart email: Stewart@acma-demo.com
```

---

### Rule 5: Email Conflict Resolution with Middle Name
**Rule**: Use `firstname.middlename.surname@acma-demo.com` when standard format conflicts exist

**Test Command:**
```powershell
Write-Host "William John Keys email: $($person3.mail)"
```

**Expected Result:**
```
William John Keys email: William.John.Keys@acma-demo.com
```
*Uses middle name because William.Keys@acma-demo.com already exists*

---

### Rule 6: Email Uniqueness with Numeric Suffix
**Rule**: Append numbers when all name combinations are exhausted

**Test Command:**
```powershell
Write-Host "Second William Keys email: $($person5.mail)"
```

**Expected Result:**
```
Second William Keys email: William.Keys1@acma-demo.com
```

---

### Rule 7: Automatic IT Admin Account Provisioning
**Rule**: IT department users automatically receive admin accounts

**Test Command:**
```powershell
Write-Host "John Smith has admin account: $($person1.hasAdminAccount)"
Write-Host "William Keys (Sales) has admin account: $($person2.hasAdminAccount)"
```

**Expected Result:**
```
John Smith has admin account: True
William Keys (Sales) has admin account: False
```

---

### Rule 8: Admin Account Attribute Inheritance
**Rule**: Admin accounts inherit `employeeNumber` and name attributes from parent user

**Test Command:**
```powershell
$adminAccount = $person1.adminAccount[0]
Write-Host "Admin account details:"
Write-Host "  Employee Number: $($adminAccount.employeeNumber)"
Write-Host "  First Name: $($adminAccount.firstName)"
Write-Host "  Surname: $($adminAccount.sn)"
```

**Expected Result:**
```
Admin account details:
  Employee Number: 1000
  First Name: John
  Surname: Smith
```

---

### Rule 9: Admin Account Naming Convention
**Rule**: Admin account name = `a-` + user account name

**Test Command:**
```powershell
Write-Host "User account: $($person1.accountName)"
Write-Host "Admin account: $($adminAccount.accountName)"
```

**Expected Result:**
```
User account: JSmi0001
Admin account: a-JSmi0001
```

---

### Rule 10: Home Folder Creation
**Rule**: Create home folders at `%temp%\acmausers\accountName`

**Test Command:**
```powershell
Write-Host "Home folders created:"
Get-ChildItem "$env:TEMP\acmausers" | ForEach-Object { Write-Host "  $($_.Name)" }
```

**Expected Result:**
```
Home folders created:
  JSmi0001
  Stew0001
  WKey0001
  WKey0002
  WKey0003
```

---

### Rule 11: Home Folder Renaming on Account Change
**Rule**: Rename home folder when account name changes

**Test Command:**
```powershell
# Change account name
$person2.accountName = "Will0001"
Save-AcmaObject $person2

Write-Host "Updated home folder path: $($person2.homeFolderPath)"
Write-Host "Current home folders:"
Get-ChildItem "$env:TEMP\acmausers" | ForEach-Object { Write-Host "  $($_.Name)" }
```

**Expected Result:**
```
Updated home folder path: %temp%\acmausers\Will0001
Current home folders:
  JSmi0001
  Stew0001
  Will0001
  WKey0002
  WKey0003
```

---

### Rule 12: Home Folder Cleanup on Deletion
**Rule**: Delete home folder when user is deleted

**Test Command:**
```powershell
Remove-AcmaObject $person5
Write-Host "Home folders after deletion:"
Get-ChildItem "$env:TEMP\acmausers" | ForEach-Object { Write-Host "  $($_.Name)" }
```

**Expected Result:**
```
Home folders after deletion:
  JSmi0001
  Stew0001
  Will0001
  WKey0002
```

---

### Rule 13: Organizational Unit Name Inheritance
**Rule**: User's `orgUnitName` matches referenced organizational unit's `displayName`

**Test Command:**
```powershell
Write-Host "IT Department display name: $($orgUnit2.displayName)"
Write-Host "John Smith's org unit name: $($person1.orgUnitName)"
```

**Expected Result:**
```
IT Department display name: IT
John Smith's org unit name: IT
```

---

### Rule 14: Direct Reports Population
**Rule**: Managers' `directReports` attribute automatically populated with subordinates

**Test Command:**
```powershell
Write-Host "John Smith's direct reports:"
foreach($report in $person1.directReports) {
    Write-Host "  $($report.accountName) ($($report.firstName) $($report.sn))"
}
```

**Expected Result:**
```
John Smith's direct reports:
  Will0001 (William Keys)
  WKey0002 (William John Keys)
  Stew0001 (Stewart)
```

## Summary
This comprehensive test suite demonstrates ACMA's capabilities in:
- **Automated provisioning**: Account and email generation with conflict resolution
- **System integration**: File system operations through exit events
- **Data inheritance**: Cross-object attribute sharing and shadow object management
- **Referential integrity**: Automatic back-link population and organizational hierarchy

**Previous step**: [Setting up the lab environment.md](Setting%20up%20the%20lab%20environment.md)

