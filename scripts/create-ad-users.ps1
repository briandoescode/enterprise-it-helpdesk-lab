
param(
    [switch]$DryRun
)

# File paths
$csvPath = Join-Path $PSScriptRoot "employees-example.csv"
$logPath = Join-Path $PSScriptRoot "onboarding.log"

# Log messages with timestamps
function Write-Log {
    param(
        [string]$Message
    )

    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

    "[$timestamp] $Message" |
        Tee-Object -FilePath $logPath -Append
}

# Load Active Directory module
Import-Module ActiveDirectory -ErrorAction Stop

# Import employee data
$employees = Import-Csv -Path $csvPath -ErrorAction Stop

# Process each employee
foreach ($employee in $employees) {

    $firstName = $employee.FirstName
    $lastName = $employee.LastName
    $fullName = "$firstName $lastName"

    # Generate username
    $username = "$($firstName.ToLower()).$($lastName.ToLower())"

    # Determine department OU
    $ouPath = "OU=$($employee.Department),DC=nexus,DC=test"

    # Verify the OU exists
    try {
        Get-ADOrganizationalUnit -Identity $ouPath -ErrorAction Stop |
            Out-Null
    }
    catch {
        $errorMessage = $_.Exception.Message
        Write-Log "ERROR: OU validation failed for ${username}: $errorMessage"
        continue
    }

    # Check for an existing account
    try {
        $existingUser = Get-ADUser -Filter "SamAccountName -eq '$username'" -ErrorAction Stop
    }
    catch {
        $errorMessage = $_.Exception.Message
        Write-Log "ERROR: User lookup failed for ${username}: $errorMessage"
        continue
    }

    if ($existingUser) {
        Write-Log "Already exists: $username"
        continue
    }

    # Create a disabled account
    try {
        New-ADUser -Name $fullName `
            -GivenName $firstName `
            -Surname $lastName `
            -SamAccountName $username `
            -UserPrincipalName "$username@nexus.test" `
            -Path $ouPath `
            -Enabled $false `
            -WhatIf:$DryRun `
            -ErrorAction Stop

        if ($DryRun) {
            Write-Log "Previewed: $username in $ouPath"
        }
        else {
            Write-Log "Created: $username in $ouPath"
        }
    }
    catch {
        $errorMessage = $_.Exception.Message
        Write-Log "ERROR: Failed to create ${username}: $errorMessage"
    }
}
