. "$PSScriptRoot/inputs/config.local.ps1"

$ErrorActionPreference = "Stop"

Connect-MgGraph -Scopes "Group.Read.All" -UseDeviceAuthentication
