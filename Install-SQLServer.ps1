<#

Due to errors related to delegation of credentials when attempting to run from a remote machine and using CREDSSP,
this script is meant to be ran locally on the machine where the SQL Server installation is to take place.

Set the variables at the top of the script to fit your environment and needs.
#>

$AuthMode     = 'Mixed'
$Feature      = 'Default'   # dbatools: Default installs Engine, Replication, FullText, Tools. Options are : Default,All,Engine,Tools,Replication,FullText,DataQuality,PolyBase,MachineLearning,AnalysisServices,ReportingServices,IntegrationServices
$Version      = 2025 # 2016, 2017, 2019, 2022, 2025
$SqlInstance  = 'sqltest'
$InstancePath = 'D:\Program Files\Microsoft SQL Server'
$MediaPath    = 'C:\SQLServerISOs\SQLServer2025-EntDevISOContents' #This is the location of extracted installation media. Extracted media is a requirement.
$DataPath     = 'D:\SQLData'
$LogPath      = 'L:\SQLLog'
$TempPath     = 'T:\SQLTempdb'
$ErrorActionPreference = 'Stop'

<#
Validate media and create directories for SQL Server installation if they do not exist 
#>
Write-Host "Preparing installation directories on $env:COMPUTERNAME"

    $SetupPath = Join-Path -Path $MediaPath -ChildPath 'setup.exe'

    if (-not (Test-Path -LiteralPath $SetupPath -PathType Leaf)) {
        throw "SQL setup.exe not found in $MediaPath"
    }

    foreach ($FolderPath in @($DataPath, $LogPath, $TempPath)) {
        if (-not (Test-Path -LiteralPath $FolderPath -PathType Container)) {
            New-Item -Path $FolderPath -ItemType Directory |
                Out-Null

            Write-Host "Created $FolderPath"
        }
    }

Write-Host "Launching installation from $env:COMPUTERNAME to $SqlInstance"

# Base parameters
$params = @{
  AuthenticationMode            = $AuthMode
  Feature                       = $Feature
  Version                       = $Version
  Path                          = $MediaPath
  SqlInstance                   = $SqlInstance
  InstancePath                  = $InstancePath
  DataPath                      = $DataPath
  LogPath                       = $LogPath
  TempPath                      = $TempPath
  PerformVolumeMaintenanceTasks = $true
}

# Prompt only when needed / desired
$EngineCredential = Get-Credential -Message "SQL Server Engine service account"
$params.EngineCredential = $EngineCredential  # supported by Install-DbaInstance 

$AgentCredential = Get-Credential -Message "SQL Server Agent service account"
$params.AgentCredential = $AgentCredential

if ($AuthMode -eq 'Mixed') {
  $SaCredential = Get-Credential -Message "sa password" -UserName "sa"
  $params.SaCredential = $SaCredential        # supported by Install-DbaInstance 
}

# Normalize Feature to list for reliable checks
$featureList = if ($Feature -is [string]) { $Feature -split '\s*,\s*' } else { @($Feature) }

if ($featureList -contains 'AnalysisServices') {
  $params.ASCredential = Get-Credential -Message "Analysis Services service account"
}
if ($featureList -contains 'IntegrationServices') {
  $params.ISCredential = Get-Credential -Message "Integration Services service account"
}
if ($featureList -contains 'ReportingServices') {
  $params.RSCredential = Get-Credential -Message "Reporting Services service account"
}


Install-DbaInstance @params

