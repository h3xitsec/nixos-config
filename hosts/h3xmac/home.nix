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
      poetry
      terraform
      opencode
      opencode-desktop
    ];
  };
  programs = {
    # Nix index for command-not-found
    nix-index.enable = true;
    nix-index-database.comma.enable = true;
    nix-plist-manager = {
      enable = true;
      options = {
        applications = {
          finder = {
            menuBar = {
              view = {
                showPathBar = true;
                showStatusBar = true;
              };
            };
            settings = {
              advanced = {
                showAllFilenameExtensions = true;
              };
              general = {
                showTheseItemsOnTheDesktop = {
                  hardDisks = false;
                  externalDisks = false;
                  connectedServers = false;
                  cdsDvdsAndiPods = false;
                };
              };
            };
          };
          systemSettings = {
            appleIntelligenceAndSiri = {
              automaticVisualLookUp = true;
              appleIntelligence = true;
              siri = {
                enable = true;
                responses = "Silent Response";
              };
              chatGpt = {
                useExtension = false;
              };
            };
            #displays.showResolutionsAsList = true;
            displays.nightShift.colorTemperature = 0.5;
            keyboard = {
              textInput = {
                capitalizeWordsAutomatically = false;
                correctSpellingAutomatically = false;
                useSmartQuotesAndDashes = false;
                addPeriodWithDoubleSpace = false;
              };
              delayUntilRepeat = 15;
              keyRepeatRate = 3;
            };
            sound = {
              soundEffects = {
                playFeedbackWhenVolumeIsChanged = false;
              };
            };
            appearance = {
              appearance = "Light";
              liquidGlass = 0.5;
              allowWallpaperTintingInWindows = true;
              sidebarIconSize = "Medium";
              showScrollBars = "Automatically based on mouse or trackpad";
              clickInTheScrollBarTo = "Jump to the next page";
              #iconAndWidgetStyle = "RegularAutomatic";
              #iconWidgetAndFolderColor = "Automatic";
              accentColor = "Multicolor";
              textHighlightColor = "Automatic";
            };
            desktopAndDock = {
              desktopAndStageManager = {
                showRecentAppsInStageManager = true;
              };
              dock = {
                automaticallyHideAndShowTheDock = {
                  enabled = false;
                };
                dockPositionOnScreen = "Bottom";
                showIndicatorsForOpenApplications = true;
                size = 36;
                magnification = {
                  enabled = true;
                  size = 48;
                };
              };
            };
            trackpad = {
              scrollAndZoom = {
                naturalScrolling = true;
              };
              pointAndClick = {
                secondaryClick = "Click or Tap with Two Fingers";
              };
            };
          };
        };
      };
    };
  };
}
