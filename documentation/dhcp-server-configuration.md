
# DHCP Server Configuration and Reservation

## Overview

Configured DHCP on Windows Server 2025 to automatically distribute IPv4 addresses and network settings to domain-joined workstations.

## Lab Environment

| Component | Configuration |
|---|---|
| DHCP Server | DC01 |
| Domain | `nexus.test` |
| Server IP | `192.168.50.10` |
| DHCP Scope | `192.168.50.100–192.168.50.200` |
| Subnet Mask | `255.255.255.0` |
| DNS Server | `192.168.50.10` |
| Reserved Client IP | `192.168.50.110` |

## Implementation

1. Installed the DHCP Server role on DC01.
2. Completed DHCP post-installation configuration and authorization in Active Directory.
3. Created and activated the `Nexus-Lab-Clients` IPv4 scope.
4. Configured DHCP options to distribute the DNS server and domain name.
5. Changed CLIENT01 from static IP addressing to DHCP.
6. Verified that CLIENT01 received an IP address from the configured scope.
7. Created a DHCP reservation for CLIENT01 using its MAC address.

## Verification

Used the following commands on CLIENT01:

`ipconfig /all`

Confirmed that DHCP was enabled and DC01 was listed as the DHCP server.

`nslookup DC01.nexus.test`

Verified that DNS successfully resolved the domain controller to `192.168.50.10`.

`ping 192.168.50.10`

Confirmed connectivity to DC01.

`ipconfig /release`

`ipconfig /renew`

Confirmed that CLIENT01 received its reserved IP address, `192.168.50.110`.

Verified the client lease and reservation in the DHCP Management Console on DC01.

## Skills Demonstrated

- Windows Server DHCP administration
- IPv4 scope configuration
- DHCP authorization in Active Directory
- DHCP reservations and MAC addressing
- DNS and DHCP integration
- Network troubleshooting and verification
