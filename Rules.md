# Rules
ACMA provides a base set of rules that can be used on attribute constructors, constructor groups, and events. The rules are broken up into two types.

## Rule Types

### Event-based rules
Event-based rules are very fast and efficient rules that look at the in-memory changes on an object. They are the lowest-cost rules to evaluate, and as such ACMA will evaluate event-based rules within a group first.

- **[Object change rule](Object%20change%20rule.md)**
- **[Attribute change rule](Attribute%20change%20rule.md)**
- **[Event rule](Event%20rule.md)**

### Comparison-based rules
Comparison-based rules compare values on an object in the database against the parameters defined in the rule.

- **[Attribute presence rule](Attribute%20presence%20rule.md)**
- **[Value comparison rule](Value%20comparison%20rule.md)**
- **[Advanced value comparison rule](Advanced%20value%20comparison%20rule.md)**

## Rule groups
Rule groups are used to do more complex evaluations of an object. Rule groups can contain any number of rules, as well as child rule groups. They allow a conditional evaluation to take place, specifying that all, any, one, or none of their child rules and rule groups must pass evaluation for the group itself to pass.

## Rule debugging
At times, you may need to debug your rules to find out why a constructor or event isn't triggering. By default, ACMA doesn't log the details of rules comparisons, but debugging can be turned on by a registry setting. 

**Important:** This setting will generate very large log files, so ensure you have plenty of disk space, and be sure to turn it back off when you have completed your investigation.

### To enable rule debugging:
Create or set the following registry value:

```
Registry Path: HKEY_LOCAL_MACHINE\Software\Lithnet\ACMA
Value Name: RuleDebugging
Type: DWORD
Value: 1
```

### To disable rule debugging:
Delete or set the following registry value:

```
Registry Path: HKEY_LOCAL_MACHINE\Software\Lithnet\ACMA
Value Name: RuleDebugging
Type: DWORD
Value: 0
```


