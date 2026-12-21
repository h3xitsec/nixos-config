{pkgs, ...}: {
  home.packages = [pkgs.nodejs]; # Includes npm

  programs.npm = {
    enable = true;
    settings = {
      prefix = "\${HOME}/.npm-global";
      cache = "\${HOME}/.npm-cache";
      init-license = "MIT";
    };
  };

  # Ensure globally installed npm binaries are in your PATH
  home.sessionPath = [
    "$HOME/.npm-global/bin"
  ];
}
