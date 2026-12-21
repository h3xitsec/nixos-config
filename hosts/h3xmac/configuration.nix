{
  pkgs,
  username,
  ...
}: {
  system = {
    primaryUser = username;
  };

  environment.systemPackages = with pkgs; [
    mas
    uv
    nodejs
  ];
  environment.variables = {
    HOMEBREW_DEVELOPER = "1";
  };
  fonts = {
    packages = with pkgs; [
      # icon fonts
      material-design-icons
      font-awesome
      nerd-fonts.symbols-only
      nerd-fonts.fira-code
      nerd-fonts.jetbrains-mono
      nerd-fonts.iosevka
    ];
  };
  programs.zsh.enable = true;
  programs.fish.enable = true;
  system.stateVersion = 6;

  nixpkgs.hostPlatform = "aarch64-darwin";

  # Sudo fingerprint
  security.pam.services.sudo_local.touchIdAuth = true;

  # Tailscale
  services.tailscale.enable = true;
}
