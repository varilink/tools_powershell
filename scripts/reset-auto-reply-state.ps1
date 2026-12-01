Set-MailboxAutoReplyConfiguration `
    -Identity "user@example.com" `
    -AutoReplyState Disabled

Set-MailboxAutoReplyConfiguration `
    -Identity "user@example.com" `
    -AutoReplyState Enabled

Get-MailboxAutoReplyConfiguration `
    -Identity "user@example.com" |
    Format-List AutoReplyState,ExternalAudience,InternalMessage
