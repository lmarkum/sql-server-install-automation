
Set-DbatoolsInsecureConnection -SessionOnly

$SQLInstance = "sqltest"
$db = "DBAUtility"
$BackupDirectory = "E:\Backups"

<#Create the DBAUtility database#>
Invoke-DbaQuery -SqlInstance $SQLInstance -Database "master" -File "C:\Users\lmarkum\Documents\codebank\CreateDBAUtility.sql"


<#Install community software and set server level options in three separate calls.
Kenneth Fisher's procedures are not in DBATools community software
Ola's Maintenance Solution only seems to install the stored procedures when using Install-DBACommunitySoftware
#>
Invoke-DbaQuery -SqlInstance $SQLInstance -Database $db  -File "C:\Users\lmarkum\Documents\codebank\SQL-Server-Scripts-main\sp_SrvPermissions.sql", "C:\Users\lmarkum\Documents\codebank\SQL-Server-Scripts-main\sp_DBPermissions.sql"

Install-DbaCommunitySoftware -SqlInstance $SQLInstance -Software FirstResponderKit, WhoIsActive, DarlingData -Database $db

<#
WeeklyFull will create weekly full, daily differential and 15 minute log backups of user databases.
System databases will be backed up daily.
#>
Install-DbaMaintenanceSolution -SqlInstance $SQLInstance -Database $db -BackupLocation $BackupDirectory -CleanupTime 1440 -LogToTable -InstallJobs -Compress ForceOn -AutoScheduleJobs WeeklyFull



