# SQL Server Installation Automation (PowerShell + DBATools + T-SQL)

Automates the installation and configuration of SQL Server using PowerShell, DBATools and T-SQL.

This script performs a full SQL Server installation and modifies system configuration. Review all parameters and adapt appropriately for your environment before use.

## Why this project

Installing SQL Server manually is:
- repetitive
- error-prone
- inconsistent across machines

This script ensures:
- consistent installs
- automated configuration

---

## Features

- Installs SQL Server silently using dbatools
- Configures SQL instance paths and settings
- Applies recommended privileges (IFI, LPIM)
- Creates a DBAUtility database and installs foundational troubleshooting procedures and Ola Hallengren's Maintenance Solution.
- Sets server level options for Cost Threshold for Parallelism, Max Server Memory, backup compression and optimize for ad hoc workloads.
- The scripting deliberately mixes the use of T-SQL and PowerShell to show that existing T-SQL scripts can be leveraged so as to avoid re-writing everything in PowerShell before automating these processes.
---

## Quick Start

Before running the script, ensure:

1. You review and update the parameters in each script.
2. DBATools is installed on the target machine. Often remote execution of the scripts will not work due to restrictions in Windows environments regarding credential delegation. In those cases, DBATools will need to be installed on the machine where the SQL Server is to be installed and configured.
3. Copy any .sql files to a central location for use with the PowerShell scripts. This location should be local to the target instance.

## Script Order

1. ExtractSQLserverISO.ps1
2. Install-SQLServer.ps1
3. Update-DBAInstance.ps1
4. DBAUtilityCompleteSetup.ps1
5. SetServerLevelOptions.ps1


## Configuration Parameters in the Install-SQLServer.ps1 file

Update these variables in the script as needed:

## powershell
$AuthMode     = 'Mixed'

$Feature      = 'Default'  
# Options: Default, All, Engine, Tools, Replication, FullText, DataQuality,
# PolyBase, MachineLearning, AnalysisServices, ReportingServices, IntegrationServices

$Version      = 2017   # Options: 2016, 2017, 2019, 2022, 2025

$SqlInstance  = 'ComputerName\InstanceName'

$InstancePath = 'C:\Program Files\Microsoft SQL Server'

$MediaPath    = 'C:\SQLServerMedia\SQL Server 2017\Developer_ENU'
# Must point to extracted installation media

$DataPath     = 'C:\SQLData'
$LogPath      = 'C:\SQLLog'
$TempPath     = 'C:\SQLTempdb'

$ErrorActionPreference = 'Stop'


To use a default account for the SQL Server service, just click "cancel" on the credentials prompt.


## powershell
.\Install-SqlServer.ps1
