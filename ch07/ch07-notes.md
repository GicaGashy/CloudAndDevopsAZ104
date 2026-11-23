# Administer Azure Storage

## Explore Azure Storage Services

- Azure Containers: A massively scalable object store for text and binary data
- Azure Tables: ideal for storing structure, non-relational data
- Azure Queues: A messaging store for reliable messaging between app components
- Azure Files: Managed file shares for cloud or on-premises deployments

## Determine Storage Account Kinds

Storage Account Kind | Recommended usage
--------------------|-------------------
Standard general-purpose v2 | Most scenarios includeing blob, file, queue, and data lake storage
Premium block blobs | High-performance workloads that require low latency and high throughput
Premium file shares | High-performance file shares for IO-intensive workloads
Premium page blobs | High-performance workloads that require low latency and high throughput

## Determine Replication Strategies (1/2)
LRS: Locally Replicated Storage
    three replicas, one region
    protects against disk, node, rack failures
    write is acknowledged when all replicas are commited
    superior to dual-parity RAID

ZRS: Zone-Replicated Storage
    Three replicas, three zones, one region
    Protects against disks, node, rack, and zone failures
    Synchronous writes to all three zones

GRS: Geographically Replicated Storage
    Six replicas, two regions
    Protects against major regional disasters
    Asynchronous copy to secondary

RA-GRS: Read-Access Geographically Replicated Storage
    GRS + read access to secondary
    Separate secondary endpoint
    Recovery point objective (RPO) delay to secondary can be queried

## Determine Replication Strategies (2/2)
GZRS: Geo-Zone-Redundant Storage
    Six replicas, 3 + 1 zones, two regions
    Protects against disk, node, rack, zone and region failures
    Synchronous writes to all three zones and asynchronous copy to secondary
RA-GZRS: Read-Access Geo-Zone-Redundant Storage
    GZRS + read access to secondary
    Separate secondary endpoint
    Recovery point objective (RPO) delay to secondary can be queried


## Access Storage
- Every object has a unique URL address - based on account name and storage type
- If you prefer you can configure a custom domain name

## Secure Storage Endpoints
- Firewalls and Virtual network restrict access to the Storage Account from specific Subnets on Virtual Networks or public IPs
- Subnet and Vnet must exist in the same Azure Region or Region Pair as the Storage Account

# Configure Blob Storage

## Implement Blob Storage
- Stores unstructured data in the cloud
- Can store any type of text or binary data
- Also referred to as object storage
- Common uses:
    - Serving images or documents directly to a browser
    - Storing files for distributed access
    - Streaming video and audio
    - Storing data for backup and restore, disaster recovery, archiving
    - Storing data for analysis by an on-premises or Azure-hosted service

## Create Blob Containers
- All blobs must be in a container
- Accounts have unlimited containers
- Containers can have unlimited blobs
- Restrict access using the public access level

## Create blob access tiers
- Hot tier - Data that is accessed or modified frequently
- Coolr tier - Data that is infrequently accessed or modified and stored for at least 30 days
- Cold tier - Data that is infrequently accessed or modified and stored for at least 90 days
- Archive - Data that can be tolerated several hours of retrieval latency and will remain in the Archive tier for at least 180 days

## Add Blob Lifecycle management Rules
- Transitioning of blobs to a cooler storage tier to optimize for performance and cost
 - Delete blobs at the end of their lifecycle
 - Apply rules to filtered paths in the Storage Account

 ## Determine Blob Objecdt Replication
 - Asynchronous to any other Region
 - Minimizes latency for read requests
 - Increases efficiency for compute workloads
 - Optimizes data distribution
 - Optimizes costs

 # Configure Storage Security
 
 ## Review Storage Security Strategies
 - Storage Service Encryption
 - Authenticated with Azure AD and RBAC
 - Client-side encryption, HTTPS, and SMB 3.0 for data transit
 - Azure disk encryption
 - Shared Access Signatures - delegated access
 - Shared Key - encrypted signature string
 - Anonymous access to containers and blobs

 ## Create Shared Access Signatures
 - Provides delegated access to resources
 - Grant access to clients without sharing your storage account keys
 - The account SAS delegates access to resources in one or more of the storage services
 - The service SAS delegates access to a resource in just one of the storage services

 ## Identify URI and SAS Parameters
 - A SAS is a gined URI that points to one ore more storage resources
 - Consists of a storage resource URI and the SAS token

 ## Determine Storage Service Encryption
 You can use your own key (next topic)

 - Protects your data for security and compliance
 - Automatically encrypts and decrypts your data
- Encrypted through 256-bit AES ancryption
- Is enabled for all new and existing storage accounts and cannot be disabled
- Is transparent to users

## Create Customer Managed Keys
- Use the Azure Key Vault to manage your encryption keys
- Create your own encryption keys and store them in a key vault
- Use Azure Key Vault's APIs to generate encryption keys
- Custom keys give you more flexibility and control

## Apply Storage Security Best Practices
- Always use HTTPS to create or distribute a SAS
- Reference stored access policies where possible
- User near-term expiration times on an ad hoc SAS
- use Storage Analytics to monitor your app
- Be careful with SAS start time
- Be specific with the resource to be accessed
- Understand that your account will be billed for any usage
- Validated data written using SAS
- Don't assume SAS is always the correct choice

# Configure Azure Files

## Compare Files to Blobs

Feature | Description | When to use
-----------------------------------
Azure files | SMB interface, client libraries, and a REST interface that allows access from anywhere to stored files | Lift and shift and application to the cloud; Store shared data across multiple virtual machines; Store dvelopment and debugging tools that need to be accessed from many virtual machines
Azure Blobs | Client libraries and REST interface that allows unstructured data (flat namespace) to be stored and accessed at a massive scale in block blobs | Support streaming and random-access scenarios; Acess application data from anywhere

## Manage Files Shares
- File share quotas
- Windows - ensure port 445 is open
- Linux - mount the drive
- MacOS - mount the drive
- Secure transfer required - SMB 3.0 encryption

## Create File Share Snapshots
- Incremental snapshot that captures the share state at a poiont in time
- Is read-only copy of your data
- Snapshot at the file share level, and restore at the file level
- Protection against application error and data corruption; Protecxtion against accidental deletions or unintended changes; General backup purposes

## Azure Storage with Tools (optional)
- Azure Storage Explorer
- The Import and Export service
- AzCopy

Lab Manage Azure Labs