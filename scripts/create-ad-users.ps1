param(
    [switch]$DryRun
)
Import-Module ActiveDirectory

$employees = Import-Csv "C:\LabScripts\employees.csv"

foreach ($employee in $employees) {
    $firstName = $employee.FirstName
    $lastName = $employee.LastName
    $fullName = "$firstName $lastName"

    $username = "$($firstName.ToLower()).$($lastName.ToLower())"
    $ouPath = "OU=$($employee.Department),DC=nexus,DC=test"

    # Check that the OU exists
    try {
        Get-ADOrganizationalUnit -Identity $ouPath -ErrorAction Stop | Out-Null
    }
    catch {
        Write-Warning "Skipping $username - OU not found: $ouPath"
        continue
    }

    # Check whether the account already exists
    $existingUser = Get-ADUser -Filter "SamAccountName -eq '$username'"

    if ($existingUser) {
        Write-Host "Already exists: $username"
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
		Write-Host "Previewed: $username in $ouPath"
    	}
	else {Write-Host "Created: $username in $ouPath"
	}

    catch {
        Write-Warning "Failed to create ${username}: $($_.Exception.Message)"
    }
}
