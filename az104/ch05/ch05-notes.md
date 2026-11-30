# Intersite Connectivity

## Configure Intersite Connectivity

### Determine VNet Peering Uses
- Two types of peering: Global and Regional
- Connects two Azure virtual networks - you can peer across subscriptions and tenants
- Peered networks use the Azure backbone for privacy and isolation
- Easy to setup, seamless data transfer, and great performance

### Determine Gateway Tansit and Connectivity Needs
- Gateway transit allows peered virtual networks to share the gateway and get access to resources
- No VPN gateway is required in the peered spoke virtual network
- Default VNet peering provides full connectivity

--> UDR: User Defined Routes
--> NVAs: Network Virtual Appliances

### Create Vnet Peering
- Allow virtual networ access settings
- Configure forwarded traffic settings
- To peering lins must be created and shown in "connected" status

### Determine Service Chaining Uses
- Leverage user-defined routes and service chaining to implmenet custom routing
- Implement Vnet hub with a network virtual appliance or a VPN gateway
- Service chaining enables you to direct traffic from one virtual network to a virtual appliance, or virtual network gateway, in a peered virtual network, through user-defined routes

## Configure Network Routing and Endpoints

### Review System Routes
* Directs network traffic between virtual machines, on-premises networks, and the internet *

- Traffic between VMs in the same subnet
- Between VMs in different subnets in the same virtual network
- Data flow from VMs to the internet
- Communication between VMs using a VNet to VNet connection VPN
- Site-to-site and ExpressRoute communication through the VPN gateway

## Identify User-Defined Routes
- A route table contains a set of rules, called routes, that specifies how packets should be routed in a virtual network
- User-defined routes are custom routes that control network traffic by defining routes that specify the next hop of the traffic flow
- The next hop can be a virtual network gateway, virtual network, internet, or a virtual appliance

### Determine Service Endpoint Uses
Endpoint limit network access to specific services

### Identify Private Link Uses
- Private connectivity to services on Azure. Traffic remains on the Microsoft network, with no publicn internet access
- Integration with on-premises and peered networks
- In the event of a security incident within your network, only the mapped resource would be accisible