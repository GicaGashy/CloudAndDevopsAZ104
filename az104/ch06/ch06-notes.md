# Configure Azure Load Balancer

## Configure a Load Balancer Solution

## Choose a Load Balancer Solution

Feature | Application Gateway | Front Door | Load Balancer | Traffic Manager
--- | --- | --- | --- | ---
Usage | Layer 7 (HTTP/HTTPS) | Layer 7 (HTTP/HTTPS) | Layer 4 (TCP/UDP) | DNS-based load balancing

## Implmenent a Public Load Balancer

- Maps public IP addresses and port number of incoming traffic to the VMs private IP address and port number, and vice versa
- Apply load balancing rules to distribute traffic across VMs or services

## Implement an Internal Load Balancer
- Directs traffic only to resources inside a virtual network or that use a VPN to access Azure infra
- Frontend IP addresses and virtual networks are never directly exposed to an internet endpoint
- Enables load balancing within a virtual network, for cross-premises virtual networks, for multi-tier apps, and for line-of-business applications

## Determine Load Balancer SKUs

Feature | Basic SKU | Standard SKU
--- | --- | ---
Backend pool size | 300 ip configs, single availability set | Up to 5000 instances
Health probes | TCP, HTTP | TCP, HTTP, HTTPS
Availability zones | No | Zone-redundant and zonal frontends for inbound and outbound traffic
Multiple frontends | By default, open to the internet | Closed to inbound connections unless opened by NSGs
SLA | No SLA | 99.99% SLA for both inbound and outbound traffic

## Create load balancer rules
- Maps a frontend IP and port combination to a set of backend pool and port combination
- Rules can be combined with NAT rules
- A NAT rule is explicitily attached to a VM (or netowkr interface) to complete the path to the target

## Configure Session Persistence (optional)

- Session persistence specifies how client traffic is handled
- None (defualt) requests can be handled by any virtual machine
- Client IP requests will be handled by the same virtual machine
- Client IP and protocol specifies that successive requests from the same address and protocl will be handled by the same virtual machine

# Configure Azure Application Gateway

## Implement Applicatoin Gateway

- Manage web app requests
- Routes traffic to a pool of web servers based on the URL ofa rquest
- The web servers can be Azure virtual machines, Azure virtual machines scale sets, Azure App Service, and even on-premises servers

## Determine App Gateway Routing
- Path-based routing
- Multiple-site routing

# Configure Network Watcher

## Describe Network Watcher Features
- IP flow verify
- Next hop
- Flow Logs
- Connection troubleshoot
- Topology

