# Help Desk Ticket #006 — Active Directory Account Lockout

## Issue Summary

A simulated employee, Alex Carter, was unable to sign in to a domain-joined Windows 11 workstation after repeated unsuccessful password attempts.

**Environment:**
- Domain: `nexus.test`
- Domain Controller: DC01 (Windows Server 2025)
- Workstation: CLIENT01 (Windows 11 Enterprise)
- User account: `alex.carter`

## Investigation

I configured a fine-grained password policy for the test account with the following settings:

| Setting | Value |
|---|---|
| Lockout Threshold | 3 failed attempts |
| Lockout Duration | 10 minutes |
| Observation Window | 10 minutes |

After simulating unsuccessful sign-in attempts, Windows displayed an account-lockout message.

I investigated the account using PowerShell:

```powershell
Get-ADUser -Identity "alex.carter" -Properties LockedOut |
Select-Object Name, LockedOut
```

**Result:** `LockedOut: True`

## Resolution

I unlocked the account using PowerShell:

```powershell
Unlock-ADAccount -Identity "alex.carter"
```

I then repeated the verification command.

**Result:** `LockedOut: False`

## Outcome

The account lockout was successfully cleared in Active Directory.

## Troubleshooting Evidence

### Account Locked

![Account Lockout](../screenshots/account-lockout/account-locked.png)

### Account Unlocked

![Account Unlocked](../screenshots/account-lockout/account-unlocked.png)

## Skills Demonstrated

- Active Directory account management
- Fine-grained password policy configuration
- PowerShell administration
- Account-lockout investigation
- Troubleshooting and verification
