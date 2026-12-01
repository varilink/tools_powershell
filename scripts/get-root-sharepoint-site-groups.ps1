. "$PSScriptRoot/connect-sharepoint.ps1"
. "$PSScriptRoot/sharepoint-functions.ps1"

Get-RootSharePointSiteGroups |
    Select-Object Role,
        @{Name = "Title"; Expression = { $_.Group.Title }},
        @{Name = "Id"; Expression = { $_.Group.Id }},
        @{Name = "LoginName"; Expression = { $_.Group.LoginName }} |
    Format-Table -AutoSize
