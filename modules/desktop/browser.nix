{ ... }: {
  programs.firefox = {
    enable = true;
    preferencesStatus = "default";
    preferences = {
      "browser.newtabpage.pinned" = builtins.toJSON [
        { url = "https://www.youtube.com/"; label = "YouTube"; }
        { url = "https://open.spotify.com/intl-it"; label = "Spotify"; }
        { url = "https://claude.ai/"; label = "Claude"; }
        { url = "https://github.com/"; label = "GitHub"; }
        { url = "https://elly2026.didattica.unipr.it/"; label = "Elly"; }
        { url = "https://www.twitch.tv/fcinter1908_official"; label = "Inter"; }
      ];
    };
  };
}
