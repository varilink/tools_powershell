# Tools - PowerShell

David Williamson @ Varilink Computing Ltd

------

This repository provides access to the Windows PowerShell along with a library of PowerShell scripts. The scripts have all been used in the support of client Microsoft 365 tenancies.

## Contents

| File/Directory                        | Description                                                                      |
| ------------------------------------- | -------------------------------------------------------------------------------- |
| `docker‑compose.yml`<br>`Dockerfile`  | Docker Compose configuration that implements and exposes a `powershell` command. |
| `scripts/`                            | Directory containing the library of PowerShell scripts - see below.              |

This repository is currently set-up to use these software versions:

- PowerShell 7.6.8
- Microsoft Graph module 2.41.2
- PnP PowerShell module 3.4.1
- Exchange Online Management module 3.10.1

## Usage

Prior to using the scripts in the `scripts/` directory, you must create a `config.local.ps1` in the `scripts/inputs/` directory. There is a template for this provided in `scripts/inputs/example.config.local.ps1`.

The template `scripts/inputs/example.config.local.ps1` contains a placeholder for `$ClientId` to be assigned the value of the client ID associated with an application registration in Microsoft Entra ID. Script that use PnP PowerShell requires this. See the `register-pnp-application.ps1` script.

The general command for running these scripts is as follows (using the example of the `connect-exchange-online.ps1` script).

```
HOST_UID=$(id -u) HOST_GID=$(id -g) docker-compose run --rm powershell ./connect-exchange-online.ps1
```

If you want to run multiple scripts interactively and retain an authenticated connection while doing so, then run the following command to enter a PowerShell console.

```
HOST_UID=$(id -u) HOST_GID=$(id -g) docker-compose run --rm powershell
```

You can then execute scripts from the console like this:

```
PS /scripts> ./root-sharepoint-site-permissions.ps1
```

When you've finished, you can exit the PowerShell console using the command `exit`.

### Scripts

`connect-exchange-online.ps1`

Connects to the Exchange Online PowerShell service. You can run this script standalone and then run adhoc commands that need to be connected. Any of the scripts in this library that need to be connected will invoke this script as a precursor.

`connect-graph.ps1`

Connects to the Graph PowerShell serivce. You can run this script standalone and then run adhoc commands that need to be connected. Any of the scripts in this library that need to be connected will invoke this script as a precursor.

`connect-sharepoint.ps1`

Connects to the SharePoint PowerShell service. You can run this script standalone and then run adhoc commands that need to be connected. Any of the scripts in this library that need to be connected will invoke this script as a precursor.

`get-mailbox-auto-reply-configuration.ps1`

Reports the mailbox auto-reply configuration for an email address that is passed on the command line as follows:

```
docker-compose run --rm powershell ./get-mailbox-auto-reply-configuration.ps1 -EmailAddress "user@example.com"
```

`get-root-sharepoint-site-groups.ps1`

Reports the access groups defined for the primary SharePoint site for a Microsoft 365 tenancy.

`register-pnp-application.ps1`

This is a template script for registering an Entra ID Application to use with PnP PowerShell. It must be edited before use to set the values of `-ApplicationName` and `-Tenant` that you require.

`reset-auto-reply-state.ps1`

Also a template script, this time for resetting the auto-reply state associated with a mailbox. Before using this script you should edit it to set the desired value for `-Identity`.

When a sender has received an auto-reply from a mailbox this is remembered and if that sender mails that same mailbox again they do not receive another auto-reply. Sometimes for testing purposes I have used this script to reset the auto-reply state so that I do get an auto-reply when sending a test email to the mailbox.

`root-sharepoint-site-permissions.ps1`

This script outputs a dump of the permissions for a SharePoint site. It will output this dump in CSV format to `scripts/outputs/RootSitePermissions.csv`.

`set-mailbox-auto-reply-configuration.ps1`

This is another template script that needs to be edited before use. It configures auto-reply for a mailbox. I've used it in order to set an auto-reply message in HTML format, which you can't do through the Microsoft 365 Admin web interface. Before using the script, you need to create a HTML file containing the message that you want to set in `scripts/inputs/autoreply.html`.

`sharepoint-functions.ps1`

Just sets SharePoint functions, i.e. doesn't do anything in itself. This script is invoked in other scripts that want to use those functions.
