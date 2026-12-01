<#

Set max server memory via PowerShell
Calling a T-SQL file, set backup compression, optimize for ad hoc workloads and cost threshold for parallelism using "SetServerLevelOptions.sql"

#>
Set-DbatoolsInsecureConnection -SessionOnly

$SQLInstance = "sqltest"
$File = "C:\Users\lmarkum\Documents\codebank\SetServerLevelOptions.sql"

Set-DbaMaxMemory -SqlInstance $SQLInstance

Invoke-DbaQuery -SqlInstance $SQLInstance -File $File
