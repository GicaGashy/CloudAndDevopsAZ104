I - Configure Subscriptions
1. Identify Regions
    https://azure.microsoft.com/global-infrastructure/locations/
    https://datacenters.microsoft.com/globe/explore
    https://datacenters.microsoft.com/globe/explore/datacenter
- a region represents a collection of datacenters
- provides flexibility and scale
- preserves data residency
- select regions close to your users
- be aware of region deployment availability
- there are global services that are region indenpendent
- regions are paired for high availability

2. Implement Azure Subscriptions
- Only identities in Azure AD, or in a directory is trusted by Azure AD can create Subscriptions
- Logical unit of Azure services that is linked to an azure account
- Security and billing boundary

3. Create Resource Groups

- Resources can only exist in one resource group
- Groups can have resources of many different types (services) and from many different regions
- Cannot be renamed
- You can move resources between groups


II - Configure Azure Policy
- Initatives are like groups of policies
- Policies are used to enforce rules and effects over your resources
- Policies can be applied at different scopes (management groups, subscriptions, resource groups)

III - Configure Role-Based Access Control
- Instead of user permissions, access is granted through roles
- Azure RBAC roles vs Entra ID roles

- Azure:
    - Manage access to Azure resources
    - Scope can be specified at multiple levels
    - Role info can be accessed in Azure Portal, Azure CLI, Azure Powershell, azure resource manager templates, REST API
- Entra ID:
    - Manage access to Entra ID resources
    - Scope is at the tenant level
    - Role information can be accessed in Azure portal, ms 365 admin center, and Microsoft Graph API, azure active direcotry powershell for graph

### Create a role definition
* Collection of permissions that lists the operations that can be performed

Every role definition includes a set of permissions that determine what actions a user or service principal can perform on Azure resources. In a JSON format, these permissions are defined using the `actions` and `notActions` properties.

Example of a role definition in JSON format:
```json
{
  "name": "exampleRole",
  "description": "An example role with specific permissions",
  "actions": [
    "Microsoft.Storage/storageAccounts/read",
    "Microsoft.Storage/storageAccounts/write"
  ],
  "notActions": [
    "Microsoft.Storage/storageAccounts/delete"
  ]
}
```

### Create a role assignment
1. Security Principal: user, group, or service principal
2. Role Definition: the role to assign
3. Scope: the scope at which the role is applied (e.g., subscription, resource group)

### Apply RBAC Authentication