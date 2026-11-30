# Administer Data Protection

## Configure File and Folder Backups

### Describe Azure Backup Benefits
- Automatic storage management
- Multiple storage options
- Unlimeted data transfer
- Data encryption
- Application consistent backup
- Long-term retention

### Implement Azure Backup Center
- Single pane of glass to manage backups across a large and distributed Azure env
- Datasource-centric management focused on what you are backing up
- Connected experiences with native integrations that enables managemet at scale

### Create ON-Premises File and Folder Backup
1. Create the recovery services vault
2. Downlaod the agent and credential file
3. Install and register agent
4. Configure the backup

### Manage the Microsoft Azure Recovery Services Agent
- Backup or recover files and folders on physical or virtual Windows Os
- No separate backup server required
- Not application aware; file, folder, and volume level restore only
- No support for Linux

## Coinfugure Vm Backups
- Snapshots: managed snapshots provide a quick and simple option for backing up VMs that use Managed Disks
- Azure Backup: Azure Backup supports app-consistent backups for both Windows and Linux VMs
- Azure Site Recovery: Azure Site Recovery protects your VMs from a major disaster scenario when a whole region experiences and outage

## Backup VMs
- Use a recovery service vault in the region where you are performing your Vm backups and choose a replication strategy for Vault
- Take snapshots (recovery points) of your data at defined intervals. These snapshots are stored in recovery services vaults
- For the Backup extension to work, the Azure VM Agent must be installed on teh Azure VM

## Implement Azure BAckup Server
- App-aware backups file/folder/volume backups, and machine state backups (bare-metal system state)
- Each machine runs the DPM/MAPBS protection agent, and teh MARS agent runs on the MABS/DPM
- Flexibility and granular scheduling options
- Manage backups for multiple in a protection group

## Manage Soft Delete
- Backup data is retained for 14 additional days
- Recover soft deletec backup items usin an Undelete operation
- Also avaialble for storage account containers and file shares
- Natively build-in for all the recovery service vaults

## Implement Azure Site Recovery
- replicate Azure VmS from one Azure region to another
- Replicate on-premises VMware VMs, Hyper-V Vms, physical servers (Win and Linux)