FROM mcr.microsoft.com/dotnet/sdk:10.0

RUN pwsh -NoLogo -NoProfile -Command                                           \
  "Set-PSRepository PSGallery -InstallationPolicy Trusted;                     \
   Install-Module Microsoft.Graph                                              \
     -RequiredVersion 2.41.2 -Scope AllUsers -Force;                           \
   Install-Module PnP.PowerShell                                               \
     -RequiredVersion 3.4.1 -Scope AllUsers -Force;                            \
   Install-Module ExchangeOnlineManagement                                     \
     -RequiredVersion 3.10.1 -Scope AllUsers -Force"

WORKDIR /scripts

ENTRYPOINT ["pwsh"]
