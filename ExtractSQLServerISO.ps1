<#
Extract a SQL Server ISO to a new directory on a remote machine
and use that directory to launch the installation of SQL Server.

Browse to where the script file is located locally.
Then run the below command to execute the local script against the remote machine 
listed in the Invoke-Command.

Call Example:
Invoke-Command -ComputerName 'sqltest' `
    -FilePath '.\ExtractSQLServerISO.ps1' `
    -ErrorAction Stop

#>

Write-Host "Running ISO extraction on $env:COMPUTERNAME"

$ISOPath = 'C:\SQLServerISOs\SQLServer2025-x64-ENU-EntDev.iso'
$ExtractedISOTargetFolder = 'C:\SQLServerISOs\SQLServer2025-EntDevISOContents'

New-Item -Path $ExtractedISOTargetFolder -ItemType Directory `
    -Force -ErrorAction Stop | Out-Null

$DiskImage = Mount-DiskImage -ImagePath $ISOPath -StorageType ISO `
    -PassThru -ErrorAction Stop

try {
    $Volume = Get-Volume -DiskImage $DiskImage -ErrorAction Stop

    if (-not $Volume.DriveLetter) {
        throw 'The mounted ISO has no drive letter.'
    }

    # For example, this produces E:\
    $ISORoot = '{0}:\' -f $Volume.DriveLetter

    Write-Host "Copying from $ISORoot to $ExtractedISOTargetFolder"

    Copy-Item -Path "$ISORoot*" `
        -Destination $ExtractedISOTargetFolder `
        -Recurse -Force -Verbose -ErrorAction Stop

    # Verify that the expected SQL Server installer was copied.
    $SetupPath = Join-Path -Path $ExtractedISOTargetFolder `
        -ChildPath 'setup.exe'

    if (-not (Test-Path -LiteralPath $SetupPath -PathType Leaf)) {
        throw "Copy completed, but setup.exe was not found at $SetupPath"
    }

    Write-Host "SQL Server installation files are ready at $ExtractedISOTargetFolder"
}
finally {
    Dismount-DiskImage -DevicePath $DiskImage.DevicePath `
        -ErrorAction Stop | Out-Null
}

# Your existing installation code can now use $SQLSourcePath.
# For example, setup.exe should be located here:
#$SetupPath = Join-Path -Path $ExtractedISOTargetFolder -ChildPath 'setup.exe'

