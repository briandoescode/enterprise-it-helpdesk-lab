# Enterprise IT & Active Directory Help Desk Lab

## Project Overview

This project simulates a small enterprise IT environment using Windows Server 2025, Windows 11 Enterprise, and Oracle VirtualBox.

The goal is to develop hands-on experience in Active Directory administration, IT support, networking, security permissions, Group Policy, and troubleshooting.

## Technologies Used

- Windows Server 2025
- Windows 11 Enterprise
- Oracle VirtualBox
- Active Directory Domain Services (AD DS)
- Windows DNS Server
- Group Policy Management
- PowerShell
- NTFS and SMB file sharing

## Lab Environment

| Machine | Role | IP Address |
|---|---|---|
| DC01 | Domain Controller, DNS Server, File Sharing | 192.168.50.10 |
| CLIENT01 | Windows 11 Domain-Joined Workstation | 192.168.50.20 |

**Domain:** `nexus.test`  
**Virtual Network:** `nexus-lab` (Internal Network)



## Network Architecture

```mermaid
flowchart LR
    subgraph LAB["VirtualBox Internal Network: nexus-lab"]
        direction LR
        DC["DC01<br/>Windows Server 2025<br/>192.168.50.10<br/>AD DS | DNS | SMB"]
        CLIENT["CLIENT01<br/>Windows 11 Enterprise<br/>192.168.50.20<br/>Domain Joined"]
        CLIENT <-->|"DNS, LDAP, Kerberos, SMB"| DC
    end
```

**Active Directory Domain:** `nexus.test`  
**Subnet:** `192.168.50.0/24`


## Implemented Features

- Installed and configured Windows Server 2025 as a domain controller.
- Created organizational units for HR, IT, Sales, and Workstations.
- Provisioned and managed Active Directory user accounts.
- Created security groups and configured NTFS and network share permissions.
- Joined a Windows 11 workstation to the domain.
- Configured and tested Group Policy restrictions.
- Simulated employee account lockouts and administrative recovery.


### Active Directory Organizational Units

Created organizational units for HR, IT, Sales, and Workstations to organize domain users and computers.

![Active Directory Organizational Units](screenshots/active-directory/organizational-units.png)


### Group Policy Configuration

Created a Group Policy Object linked to the Sales OU to restrict desktop background changes.

Verified the policy applied to Jessica Brown (Sales) but not Sarah Johnson (HR), demonstrating organizational-unit-based policy targeting.

**Group Policy linked to Sales OU**

![Sales GPO](screenshots/group-policy/sales-gpo.png)

**Policy verification on CLIENT01**

![Applied Group Policy](screenshots/group-policy/sales-gpo-result.png)

## Help Desk Troubleshooting Simulations

| Scenario | Skills Demonstrated |
|---|---|
| User provisioning | Account creation and password management |
| Employee offboarding | Account disabling and verification |
| Shared folder access | NTFS, SMB, security groups |
| Unauthorized access | Least privilege and access control |
| Account lockout | Fine-grained password policies, PowerShell |
| Group Policy verification | GPO application and `gpresult` |


### Detailed Troubleshooting Reports

- [Ticket #006 — Account Lockout and Recovery](helpdesk-tickets/006-account-lockout.md)
- [Ticket #007 — DNS Resolution Failure](helpdesk-tickets/007-dns-resolution-failure.md)


### Infrastructure Configuration

- [DHCP Server Configuration and Reservation](documentation/dhcp-server-configuration.md)

### Active Directory User Provisioning Automation

Developed a PowerShell script to automate employee account
creation from a CSV file.

The script generates usernames, validates target Organizational
Units, checks for existing accounts, and creates new users in
a disabled state.

Successfully tested duplicate-account detection by running
the script multiple times.

**Source Code:**
[PowerShell User Provisioning Script](scripts/create-ad-users.ps1)

**Sample Data:**
[Employee CSV](scripts/employees-example.csv)


### Automated Security Group Assignment

Developed a PowerShell script to assign employees to
department-specific Active Directory security groups.

The script reads CSV employee data, maps departments to
security groups, verifies existing memberships, and
supports dry-run testing using `-WhatIf`.

Verified correct memberships for HR, IT, and Sales,
and tested repeated execution without duplicate changes.

**Source Code:** [assign-ad-groups.ps1](scripts/assign-ad-groups.ps1)

**Verification Screenshot:**

![Group Membership Verification](screenshots/powershell-automation/group-membership-verification.png)


## Project Status

This is an ongoing hands-on lab. Additional troubleshooting scenarios, screenshots, technical documentation, and PowerShell scripts will be added as the environment develops. 