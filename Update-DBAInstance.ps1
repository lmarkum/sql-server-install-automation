<#

Run this locally on the SQL Server that you want to update so that it will make the directory if it doesn't
exist and then use that directory to hold the update files it downloads.
#>

Set-DbatoolsInsecureConnection -SessionOnly

$computername = "sqltest"
$Path = "C:\SQLServerISOs\updatefiles"


If (-NOT (Test-Path -literalpath  $Path -PathType Leaf)){

 New-Item -Path $Path -ItemType Directory |
                Out-Null

            Write-Host "Created $Path"
            }

# Refresh the SQL Server build reference index
Write-Host "Updating SQL Server build reference index..."

Update-DbaBuildReference -EnableException -ErrorAction Stop

Update-DbaInstance -ComputerName $computername -Path $Path -Restart -Download


