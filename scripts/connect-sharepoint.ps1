. "$PSScriptRoot/inputs/config.local.ps1"

$ErrorActionPreference = "Stop"

Connect-PnPOnline `
    -Url "https://$SharePointHost/" `
    -DeviceLogin `
    -ClientId $ClientId `
    -ErrorAction Stop
