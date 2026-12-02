Set-DbatoolsInsecureConnection -SessionOnly

$computername = "sqltest"
$Path = "C:\SQLServerISOs\updatefiles"
Update-DbaInstance -ComputerName $computername -Path $Path -Restart -Download


