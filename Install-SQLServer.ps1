$AuthMode     = 'Mixed'
$Feature      = 'Default'   # dbatools: Default installs Engine, Replication, FullText, Tools. Options are : Default,All,Engine,Tools,Replication,FullText,DataQuality,PolyBase,MachineLearning,AnalysisServices,ReportingServices,IntegrationServices
$Version      = 2017 ## 2016, 2017, 2019, 2022, 2025
$SqlInstance  = 'Switzer\SQL2017Test'
$InstancePath = 'C:\Program Files\Microsoft SQL Server'
$MediaPath    = 'C:\SQLServerMedia\SQL Server 2017\Developer_ENU' #This is the location of extracted installation media. Extracted media is a requirement.
$DataPath     = 'C:\SQLData'
$LogPath      = 'C:\SQLLog'
$TempPath     = 'C:\SQLTempdb'
$ErrorActionPreference = 'Stop'


if (-not (Test-Path $MediaPath)) { throw "SQL setup media path not found: $MediaPath" }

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
$params.EngineCredential = $EngineCredential  # supported by Install-DbaInstance [1](https://onedrive.live.com/?id=23af3865-d5d0-4154-a30d-23de958e31fb&cid=f1d038831208603d&web=1)

if ($AuthMode -eq 'Mixed') {
  $SaCredential = Get-Credential -Message "sa password" -UserName "sa"
  $params.SaCredential = $SaCredential        # supported by Install-DbaInstance [1](https://onedrive.live.com/?id=23af3865-d5d0-4154-a30d-23de958e31fb&cid=f1d038831208603d&web=1)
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