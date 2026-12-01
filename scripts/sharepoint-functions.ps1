function Get-RootSharePointSiteGroups {
    [PSCustomObject]@{
        Role  = "Owners"
        Group = Get-PnPGroup -AssociatedOwnerGroup -ErrorAction Stop
    }

    [PSCustomObject]@{
        Role  = "Members"
        Group = Get-PnPGroup -AssociatedMemberGroup -ErrorAction Stop
    }

    [PSCustomObject]@{
        Role  = "Visitors"
        Group = Get-PnPGroup -AssociatedVisitorGroup -ErrorAction Stop
    }
}
