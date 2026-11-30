# AZ - 104500A - Administer Viritaul Networking

## Configure Virtual Networks

### Plan Virtual Networks
- Logical representation of your own network
- Create a dedicated private cloud-only virtual network
- Securely extend your datacenter with virtual networks
- Enable hybrid cloud scenarios

### Create Virtual networks
- Create new virtual networks any time
- Add virtual networks when you create a virtual machine
- Define the address space, and at least one subnet
- Check for overlapping address spaces

### Create Subnets
- A virtual network can be segmented into one or more subnets
- Subnets provide logical divisions within your network
- Subnets can help improve security, increase performance, and make it easier to manage the network
- Each subnet must have a unique address range - cannot overlap with other subnets in the vnet in the subscription

** Bastion needs a dedicated subnet **
** Gateway subnet needs a dedicated subnet **
** 5 ip address azure reservers **

### Plan IP Addressing

Vnets, on-premises networks, VPN gateways, Express Routes <--- PRIVATE IP ADDRESS ---> [AZURE RESOURCES] ---> Public IP address -> Internet, Public facing services

- Private IP addresses - used within an Vnet, and your on-premises network, when you use a VPN gateway or ExpressRoute circuit to extend your network to Azure

- Public IP addresses - used for communication with the Internet, including Azure public-facing services

### Create Public IP Addresses
- Available in ipv4 or ipv6
- Basic vs Standard SKU
- Dynamic vs Static
- Microsoft vs. internet routing

### Associate Public IP Addresses
VM -> NIC; dynamic and static
Load Balancer -> Front-end config; dynamic and static
VPN Gateway -> Gateway IP config; dynamic and static
Application Gateway -> Front-end config; dynamic and static

### Allocate or Assing Private IP Addresses
Vm -> NIC; dynamic and static
Internal Load Balancer -> Front-end config; dynamic and static
Application Gateway -> front-end config; dynamic and static

- Dynamic (default). Azure assigns the next available unassigned or unreserved IP address in the subnet

## Configure Network Security Groups

### Implement Network Security Groups

- Limits network traffic to resrouces in a vnet
- Lists the security rules that allow or deny inbound or outbound network traffic
- Associated to a subnet or a network interface
- Can be associated multiple times

### Determine NSG Rules

- Inbound security rules
- Outbound security rules

- Security rules in NSGs enable you to filter network traffic that can flow in and out of vnet subnets and network interfaces
- There are default security rules. you cannot delete the default rules, but you can add othe rrules with a higher priority

100 - 4096

### Determine NSG Effective Rules
- NSGs are evaluated independently for the subnet and NIC
- An 'allow' rules must exist at both levels to traffic to be admitted
- Use the Effective Rules link if you are not sure which security rules are being applied

### Create NSG rules
- Source (Any, IP address, my ip address, service, tags, and application security groups)
- Destination (Any, IP address, my ip address, service, tags, and application security groups)
- Service (HTTPS, SSH, RDP, DNS, POP3, custom)
- Priority - The lower the number, the higher the priority

### Implement Application Security Groups
- Extends your application's structure
- ASGs logcially group vms, web servers, app servers
- Define rules to control the traffic flow
- Wrap the ASG with an NSG for added security

## Configure Azure DNS

### DNS - Domain Name System: key takeaways:
- DNS is a hierarchical and decentralized naming system for computers, services, or other resources connected to the Internet or a private network
- DNS translates domain names to IP addresses, allowing browsers to load Internet resources

### Identify DNS and Custom Domains
- When you create a new AAD Tenant, a new default domain is created.
- The domain has initial domain name in the form of <domain>.onmicrosoft.com
- You can customize/change the name
- After the custom name is added it must be verified - this demonstrates owenership of the domain

### Create DNS Zones
- A DNS zone hosts of the DNZ records for a domain
- Where multiple zones share the same name, each instance is assigned different name server addresses
- Root/Parent domain is registered at the registrar and pointed to Azure NS

### Delegate DNS Domains
- When delegatin a domain to Azure DNS, you must the name server names provided by Azure DNS - use all four
- Once the DNZ zone is created, update the parent registrar
- For child zones, register the NS records in the parent domain zone

### Add DNS Record Sets
- A record set is a collection of records in a zone that have the same name and are the same type
- You can add up to 20 records to any record set
- A record set cannot contain two identical records
- Changing the drop-down Type, changes the information required

### Plan for Private DNS Zones
- Use your own custom domain names
- Provides name resolution for VMs within a VNet and between VNets
- Automatic hostanme record management
- Removes the need for custom DNS solutions
- Use all common DNS records types
- Available in all Azure regions

