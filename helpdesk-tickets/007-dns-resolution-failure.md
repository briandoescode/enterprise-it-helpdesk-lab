
# Help Desk Ticket #007 — DNS Resolution Failure

## Issue Summary

An employee workstation was unable to resolve the domain controller's hostname, `DC01.nexus.test`, despite having network connectivity.

**Environment:**
- Workstation: CLIENT01 — Windows 11 Enterprise
- Domain Controller: DC01 — Windows Server 2025
- Domain: `nexus.test`
- Workstation IP: `192.168.50.20`
- DNS Server: `192.168.50.10`
- Misconfigured DNS Server: `192.168.50.99`
## Investigation

Checked the workstation's network configuration using:

```cmd
ipconfig /all
```

Identified that CLIENT01 was configured to use an incorrect DNS server, `192.168.50.99`.

Tested connectivity to the domain controller:

```cmd
ping 192.168.50.10
```

The ping succeeded, confirming that basic IP connectivity was functioning.

Tested hostname resolution:

```cmd
nslookup DC01.nexus.test
```

The DNS lookup timed out, demonstrating that hostname resolution was not functioning.

## Root Cause

CLIENT01 was configured to use `192.168.50.99` as its Preferred DNS server instead of the Active Directory DNS server at `192.168.50.10`.

## Resolution

Restored the Preferred DNS server on CLIENT01 to `192.168.50.10` through the Windows network adapter IPv4 settings.

## Outcome

Successfully restored DNS resolution on CLIENT01 by correcting
the Preferred DNS server from 192.168.50.99 to 192.168.50.10.

Verified the fix using `nslookup DC01.nexus.test`,
which successfully returned 192.168.50.10.

The issue was resolved.

## Troubleshooting Evidence

### DNS Resolution Failure

CLIENT01 was configured with an incorrect DNS server
(192.168.50.99), causing DNS requests to time out.

![DNS Resolution Failure](../screenshots/dns-troubleshooting/dns-timeout.png)

### DNS Resolution Restored

Corrected CLIENT01's Preferred DNS server to 192.168.50.10.

Verified that DC01.nexus.test successfully resolved to 192.168.50.10.

![DNS Resolution Restored](../screenshots/dns-troubleshooting/dns-resolved.png)

## Skills Demonstrated

- IPv4 network configuration
- DNS troubleshooting
- Command Prompt diagnostics
- IP connectivity testing
- Root cause identification
- Windows network adapter administration
