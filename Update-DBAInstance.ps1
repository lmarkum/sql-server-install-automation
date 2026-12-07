Set-DbatoolsInsecureConnection -SessionOnly

$computername = "sqltest"
$Path = "C:\SQLServerISOs\updatefiles"

# Refresh the SQL Server build reference index
Write-Host "Updating SQL Server build reference index..."

Update-DbaBuildReference -EnableException -ErrorAction Stop

Update-DbaInstance -ComputerName $computername -Path $Path -Restart -Download


