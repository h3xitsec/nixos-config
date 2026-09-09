{
  pkgs,
  username,
  ...
}: {
  home = {
    stateVersion = "26.05";
    username = username;

    packages = with pkgs; [
      code-cursor
      # caffeine
      # telegram-desktop
      wireshark
      unrar
      protonmail-desktop
      nil
    ];
  };
  targets.darwin.defaults = {
    "com.apple.finder" = {
      AppleShowAllFiles = true;
    };
    loginwindow = {
      GuestEnabled = false;
      DisableConsoleAccess = true;
      SHOWFULLNAME = true;
    };
    finder = {
      AppleShowAllFiles = false; # hidden files
      AppleShowAllExtensions = true; # file extensions
      _FXShowPosixPathInTitle = true; # title bar full path
      ShowPathbar = true; # breadcrumb nav at bottom
      ShowStatusBar = true; # file count & disk space
      NewWindowTarget = "Home"; # new window target
    };
    trackpad = {
      Clicking = true; # enable tap to click
      TrackpadRightClick = true; # enable two finger right click
      TrackpadThreeFingerDrag = true; # enable three finger drag
    };
    NSGlobalDomain = {
      # `defaults read NSGlobalDomain "xxx"`
      "com.apple.mouse.tapBehavior" = 1;
      "com.apple.swipescrolldirection" = true; # enable natural scrolling(default to true)
      "com.apple.sound.beep.feedback" = 0; # disable beep sound when pressing volume up/down key
      AppleInterfaceStyle = "Light"; # dark mode
      AppleKeyboardUIMode = 3; # Mode 3 enables full keyboard control.
      ApplePressAndHoldEnabled = true; # enable press and hold

      # If you press and hold certain keyboard keys when in a text area, the key’s character begins to repeat.
      # This is very useful for vim users, they use `hjkl` to move cursor.
      # sets how long it takes before it starts repeating.
      InitialKeyRepeat = 15; # normal minimum is 15 (225 ms), maximum is 120 (1800 ms)
      # sets how fast it repeats once it starts.
      KeyRepeat = 3; # normal minimum is 2 (30 ms), maximum is 120 (1800 ms)

      NSAutomaticCapitalizationEnabled = false; # disable auto capitalization
      NSAutomaticDashSubstitutionEnabled = false; # disable auto dash substitution
      NSAutomaticPeriodSubstitutionEnabled = false; # disable auto period substitution
      NSAutomaticQuoteSubstitutionEnabled = false; # disable auto quote substitution
      NSAutomaticSpellingCorrectionEnabled = false; # disable auto spelling correction
      NSNavPanelExpandedStateForSaveMode = true; # expand save panel by default
      NSNavPanelExpandedStateForSaveMode2 = true;
      NSAutomaticWindowAnimationsEnabled = false;
    };
    CustomUserPreferences = {
      "com.apple.screensaver" = {
        # Require password immediately after sleep or screen saver begins
        askForPassword = true;
        askForPasswordDelay = 0;
      };
      ".GlobalPreferences" = {
        # automatically switch to a new space when switching to the application
        AppleSpacesSwitchOnActivate = true;
        "com.apple.mouse.scaling" = 7.0;
      };
      NSGlobalDomain = {
        # Add a context menu item for showing the Web Inspector in web views
        WebKitDeveloperExtras = true;
        "com.apple.mouse.linear" = false;
      };
      "com.apple.finder" = {
        ShowExternalHardDrivesOnDesktop = true;
        ShowHardDrivesOnDesktop = false;
        ShowMountedServersOnDesktop = true;
        ShowRemovableMediaOnDesktop = true;
        _FXSortFoldersFirst = true;
        # When performing a search, search the current folder by default
        FXDefaultSearchScope = "SCcf";
      };
      "com.apple.desktopservices" = {
        # Avoid creating .DS_Store files on network or USB volumes
        DSDontWriteNetworkStores = true;
        DSDontWriteUSBStores = true;
      };
      "com.apple.spaces" = {
        "spans-displays" = 0; # Display have seperate spaces
      };
      "com.apple.WindowManager" = {
        EnableStandardClickToShowDesktop = 0; # Click wallpaper to reveal desktop
        StandardHideDesktopIcons = 0; # Show items on desktop
        HideDesktop = 0; # Do not hide items on desktop & stage manager
        StageManagerHideWidgets = 0;
        StandardHideWidgets = 0;
      };
      "com.apple.screencapture" = {
        location = "~/Desktop";
        type = "png";
      };
      "com.apple.AdLib" = {
        allowApplePersonalizedAdvertising = false;
      };
      # Prevent Photos from opening automatically when devices are plugged in
      "com.apple.ImageCapture".disableHotPlug = true;
    };
  };
  programs = {
    # Nix index for command-not-found
    nix-index.enable = true;
    nix-index-database.comma.enable = true;
  };
}
