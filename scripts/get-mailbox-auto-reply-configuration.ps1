param (
    [Parameter(Mandatory = $true)]
    [string]$EmailAddress
)

. "$PSScriptRoot/connect-exchange-online.ps1"

Get-MailboxAutoReplyConfiguration `
    -Identity $EmailAddress |
    Format-List `
        AutoReplyState,
        ExternalAudience,
        InternalMessage,
        ExternalMessage
