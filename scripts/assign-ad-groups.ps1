
param(
    [switch]$DryRun
)

Import-Module ActiveDirectory -ErrorAction Stop

$employees = Import-Csv (Join-Path $PSScriptRoot "employees-example.csv")

# Map departments to security groups
$groupMap = @{
    "HR"    = "HR-Shared-Access"
    "IT"    = "IT-Employees"
    "Sales" = "Sales-Employees"
}

foreach ($employee in $employees) {

    $username = "$($employee.FirstName.ToLower()).$($employee.LastName.ToLower())"
    $department = $employee.Department

    if (-not $groupMap.ContainsKey($department)) {
        Write-Warning "Unknown department for $username"
        continue
    }

    $groupName = $groupMap[$department]

    try {
        $user = Get-ADUser -Identity $username -Properties MemberOf -ErrorAction Stop
        $group = Get-ADGroup -Identity $groupName -ErrorAction Stop

        if ($user.MemberOf -contains $group.DistinguishedName) {
            Write-Host "Already a member: $username -> $groupName"
            continue
        }

        Add-ADGroupMember -Identity $groupName `
            -Members $user `
            -WhatIf:$DryRun `
            -ErrorAction Stop

        if ($DryRun) {
            Write-Host "Previewed: $username -> $groupName"
        }
        else {
            Write-Host "Added: $username -> $groupName"
        }
    }
    catch {
        $errorMessage = $_.Exception.Message
        Write-Warning "Failed for ${username}: $errorMessage"
    }
}
