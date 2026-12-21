{...}: {
  homebrew = {
    enable = true;
    onActivation.cleanup = "uninstall";
    onActivation.autoUpdate = true;
    onActivation.upgrade = true;
    masApps = {
      "Amphetamine" = 937984704;
      "Locally AI - Local AI Chat" = 6741426692;
      "Tailscale" = 1475387142;
      "1Password for Safari" = 1569813296;
      #"Pages" = 409201541;
      "Xcode" = 497799835;
      "Pixelmator Pro" = 1289583905;
    };
    taps = [];
    brews = [
      #"container"
      "databricks"
    ];
    casks = [
      "caido"
      "1password"
      #"logi-options+"
      "autodesk-fusion"
      "parsec"
      "bambu-studio"
      "github"
      "microsoft-office"
      "obsidian"
      "ollama-app"
      "docker-desktop"
      # "google-earth-pro"
      "macshot"
      "cf-keylayout"
      "ghostty"
      "claude"
      "tor-browser"
      "unity-hub"
      "blender"
      "lm-studio"
      "google-chrome"
      "qflipper"
      "protonvpn"
      #"steam"
      "opencode-desktop"
      "azure-cli"
      "grok-bot"
      "deepseek-harness"
      "codex"
    ];
  };
}
