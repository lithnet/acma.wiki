# Lab Environment Definition
This demonstration environment allows you to setup a database and basic set of rules that can be used to experiment with ACMA functionality. The demonstration does not require any MAs to be set up in the synchronization service to function, although nothing prevents you from doing so.
The lab will demonstrate how to configure a database, schema, and create objects using [PowerShell.md](PowerShell.md).

## Prerequisites

- Sysadmin rights on an SQL server to create the demo database
- The [ACMA Editor](Installation.md) component must be installed, and its associated prerequisites
- Copy the [demo ACMA configuration file](resources/demo ACMA configuration file) to C:\AcmaDemo

## Lab environment description
### Business rules
The lab environment implements the following business rules:

- If a user has a first name and surname, then an accountName must be generated in the format of FNNNxxxx, where F is the first letter of the first name, NNN is the first three letters of the surname, and xxxx is a number used to make the username unique.
- If a user has only a surname, then an accountName must be generated in the format NNNNxxxx, where N is the first 4 letters of the surname, and xxxx is a number used to make the username unique.
- All users must be assigned a unique unix UID, starting from the value 20000 and incrementing each time it is issued
- Each user must have an email address in the format of firstName.surname@acma-demo.com, or surname@acma-demo.com if the user has no first name
- If the email address already exists, the format firstname.middlename.surname@acma-demo.com should be used, provided a middle name is present.
- If that email address already exists or the user has no middle name, then a number can be appended to the name to make it unique.
- All users in the IT department must be automatically issued with an admin account alongside their normal user account
- A user's admin account must have the same `employeeNumber` and name attributes as the user
- A user's admin account must be the user's `accountName`, prefixed with `a-`
- Each user must have home folder created for them at the location `%homeFolderPathRoot%\accountName`
- If the user's accountName changes, the home folder needs to be renamed
- If the user is deleted, the home folder needs to be deleted
- Each user must have an `orgUnitName` attribute that corresponds to the displayName of the organizational unit they are assigned to
- All people who supervise other staff members need to have their `directReports` attribute populated with the people who report to them

The [acma-demo.acmax](resources/acma-demo.acmax) comes pre-configured with these business rules. Download this file and place on the machine where you are running the demo from.

### Account Name Generation Examples
| Scenario | Format | Example |
|----------|---------|---------|
| First name + surname | `FNNNxxxx` | John Smith → `jsmi0001` |
| Surname only | `NNNNxxxx` | Smith → `smit0001` |

Where F = first letter of first name, NNN/NNNN = first 3-4 letters of surname, and xxxx = unique number for conflict resolution.

### Object classes
The lab environment will define three [Object classes.md](Object%20classes.md). 

- A `person` object class
- An `orgUnit` object class
- An `adminAccount` object class, which is a [shadow object](Shadow%20objects.md) class that inherits from person

### Attribute bindings
Along with the standard [Attribute bindings.md](Attribute%20bindings.md) that you may find on a person object (`firstName`, `sn`, etc), to demonstrate the inheritance functionality in ACMA, we will inherit the `displayName` of the referenced `orgUnit` assigned to the person, and present that on the person as `orgUnitName`.
We will also create a [reference back-link](Reference%20back-linking.md), so that the `directReports` attribute on a person, is populated by all the people that have a reference to that person as their `manager`.
The `adminAccount` shadow object will also automatically inherit the `employeeNumber` and name-related attributes directly from the parent person object.
### Constants
The lab setup creates two [Constants.md](Constants.md)

| Constant | Description |
| --- | --- |
| homeFolderPathRoot | The base path where home folders will be created |
| mailSuffix | The domain-part suffix of the email address that will be generated for each person |

### Sequences
The lab setup creates one [sequence](Sequences.md) in the database.

| Sequence | Description |
| --- | --- |
| unixUid | This is an incrementing value starting at 20,000 which gives each user a unique unix UID number |

Next step: [Setting up the lab environment.md](Setting%20up%20the%20lab%20environment.md)

