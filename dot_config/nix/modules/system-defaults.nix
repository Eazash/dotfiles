{ ... }:
{
  system.activationScripts.preActivation.text = ''
    mkdir -p "$HOME/Pictures/Screenshots"
  '';

  system.defaults = {
    dock = {
      autohide = true;
      mineffect = "scale";
      mru-spaces = false;
      show-recents = false;
      showAppExposeGestureEnabled = true;
      persistent-apps = [
        "/System/Applications/Apps.app"
        "/Applications/Brave Browser.app"
        "/Applications/iTerm.app"
        "/Applications/Visual Studio Code.app"
        "/Applications/Spotify.app"
        "/System/Applications/Mail.app"
        "/Applications/Linear.app"
        "/Applications/Discord.app"
        "/Applications/Conductor.app"
        "/Applications/Telegram.app"
        "/System/Applications/Calendar.app"
      ];
    };
    # Separate Spaces per display: each display gets its own menu bar, and the
    # Dock and Cmd+Tab switcher can move to whichever display is in use.
    spaces.spans-displays = false;
    finder.AppleShowAllExtensions = true;
    finder.FXPreferredViewStyle = "clmv";
    loginwindow.LoginwindowText = null;
    screencapture.location = "~/Pictures/Screenshots";
    screensaver.askForPasswordDelay = 10;
    menuExtraClock.ShowDate = 0;
    WindowManager.StandardHideDesktopIcons = true;
    universalaccess.reduceMotion = true;
    CustomUserPreferences = {
      NSGlobalDomain = {
        NSStatusItemSpacing = 4;
      };
    };
  };
}
