# SQL Server Installation Automation (PowerShell + dbatools)

Automates the installation and configuration of SQL Server using PowerShell and dbatools.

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

---

## Quick Start



Before running the script, ensure:

1. SQL Server installation media is **extracted** and accessible locally (ISO must be unpacked).
2. You have a separate process/script for **post-install configuration** (MAXDOP, memory, etc.).
3. You review and update the parameters below.
4. Ensure all paths exist or will be created prior to execution.


## Configuration Parameters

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
