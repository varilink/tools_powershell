. "$PSScriptRoot/connect-sharepoint.ps1"
. "$PSScriptRoot/sharepoint-functions.ps1"

$SiteUrl = "https://$SharePointHost/"
$OutputFile = Join-Path $PSScriptRoot "outputs/RootSitePermissions.csv"

$Groups = Get-RootSharePointSiteGroups

$Report = foreach ($SiteGroup in $Groups) {
    try {
        $Group = $SiteGroup.Group
        $Members = Get-PnPGroupMember -Identity $Group.Id -ErrorAction Stop

        foreach ($Member in $Members) {
            [PSCustomObject]@{
                SiteUrl       = $SiteUrl
                Group         = $Group.Title
                MemberName    = $Member.Title
                Email         = $Member.Email
                LoginName     = $Member.LoginName
                PrincipalType = $Member.PrincipalType
            }
        }
    }
    catch {
        Write-Warning "Could not retrieve group '$($SiteGroup.Group.Title)': $_"
    }
}

$Report |
    Sort-Object Group, MemberName |
    Export-Csv -Path $OutputFile -NoTypeInformation -Encoding utf8

Write-Host "Exported $(@($Report).Count) entries to $OutputFile"
