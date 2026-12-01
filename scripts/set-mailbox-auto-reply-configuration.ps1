
$html = Get-Content -Path "./inputs/autoreply.html" -Raw

$html

Set-MailboxAutoReplyConfiguration `
    -Identity "user@example.com" `
    -AutoReplyState Enabled `
    -InternalMessage "" `
    -ExternalMessage $html `
    -ExternalAudience All
