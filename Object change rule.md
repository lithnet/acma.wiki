# Object Change Rule
The Object Change Rule is one of the simplest rules in ACMA, providing fundamental control over when business logic executes based on the type of operation being performed on an object.

## Supported Change Types

### Object Operations
| Operation | Description | When It Occurs | Common Use Cases |
|-----------|-------------|----------------|------------------|
| **Added** | New object creation | Object exported to ACMA for first time | Initial provisioning, welcome processes |
| **Updated** | Existing object modification | Object already exists and is being changed | Attribute updates, status changes |
| **Deleted** | Object removal | Object is being removed from system | Cleanup, deprovisioning, archival |
| **Undeleted** | Object restoration | Previously deleted object is being restored | Recovery processes, reactivation |
