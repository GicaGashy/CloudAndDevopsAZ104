# Manage Virtual Machines

## Configure VMs

### Review Cloud Services Responsibilities

### Plan Virtual Machines
- Start with the network
- Name the virtual machine
- Choose a location
    - Each region has different hardware and service capabilities
    - Locate Virtual machines as close as possible to your users and to ensure compliance and legal obligations
- Consider Pricing

### Determine VM Sizing
- General Purpose: balances CPU to memory ration
- Compute optimized: High CPU to memory ratio
- Memory optimized: High memory to cpu ratio
- Storage optimized: High disk throughput and I/O
- GPU: Specilized virtual machines targeted for heavy graphic rendering and video editing
- High performance compute: our fastes and most powerful CPU virtual machines

### Determine Vm Storage
- Each Azure VM has two or more disks:
    - OS disk
    - Temporary disk (not all SKUs have one, content can be lost)
    - Data disks (optional)
- OS and data disks reside in Azure Storage accounts
    - Azure-based storage service
    - Standard hdd, ssd or premium ssd or ultra ssd

### Connect to Vm
- Bastion Subnet for RDP/SSH thorugh the portal over ssl
- Remode Desktop Protocol for Windows-based Vms
- Secure Shell Protocol for Linux based VMs

### Setup Avaiilability Sets
- Configure multiple vms in an Availabilitiy set
- Configure each app tier into sparate availability sets
- Combine a load balancer with availiability sets

### Review Update and Fault Domains
- Update Domains: allows Azure to perform incremental or rolling upgrades across a deployment. During planned maintenance, only one update domain is rebooted at a time.
- Fault Domains: are a group of Vms that share a common set of hardware, swtichtes, that share a single point of failure. Vms in an availability set are placed in at least two fault domains

### Review Availability Zones
- Unique physical location in a region
- Includes datacenters with independent power, cooling, and networking
- Protects from datacenter failures
- Combines update and fault domains
- Provides 99.99% SLA

### Compare Vertical to Horizontal Scaling

- Vertical scaling (scale up and scale down) is the process of increasing or decreasing power to a single instance of a workload; usually manual
- Horizontal scaling (scale  out and scale in) is the process of increasing or decreasing the number of instances of a workload; frequentely automated

### Create scale sets
- Instance count. Number fo VMs in the scales set (0 to 1000)
- Instance size. The size of each vm in the scale set
- Azure spot instance. Unused capacity at a discounted rate
- Use managed disks
- Enable scaling beyond

### Configure Autoscale
- Define a minimum, max, and default number of VM instances
- Create more advanced scale sets with scale out and scale in parameters