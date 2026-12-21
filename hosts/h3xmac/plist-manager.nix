{...}: {
  programs.nix-plist-manager = {
    enable = true;
    options = {
      applications = {
        systemSettings = {
          #wiFi.askToJoinHotspots = "Ask To Join";
          #wiFi.askToJoinNetworks = "Ask";
          #wiFi.requireAdministratorAuthorizationTo.changeNetworks = false;
          #wiFi.requireAdministratorAuthorizationTo.turnWiFiOnOrOff = false;
          #wiFi.showLegacyNetworksAndOptions = true;
          network = {
            firewall = {
              firewall = true;
              options = {
                automaticallyAllowBuiltInSoftwareToReceiveIncomingConnections = true;
                automaticallyAllowDownloadedSignedSoftwareToReceiveIncomingConnections = true;
                enableStealthMode = true;
                blockAllIncomingConnections = true;
              };
            };
          };
          lockScreen.loginWindowShows = "Name and password";
          lockScreen.showPasswordHints = false;
        };
      };
    };
  };
}
