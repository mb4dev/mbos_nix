{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    bibata-cursors
  ];

  environment.variables = {
    XCURSOR_THEME = "Bibata-Modern-Ice";  
    XCURSOR_SIZE = "24";
  };

  services.displayManager.sddm = {
    settings = {
      Theme = {
        CursorTheme = "Bibata-Modern-Ice";
        CursorSize = "24";
      };
    };
  };

  environment.etc."gtk-3.0/settings.ini".text = ''
    [Settings]
    gtk-cursor-theme-name=Bibata-Modern-Ice
    gtk-cursor-theme-size=24
  '';

  environment.etc."gtk-4.0/settings.ini".text = ''
    [Settings]
    gtk-cursor-theme-name=Bibata-Modern-Ice
    gtk-cursor-theme-size=24
  '';
  qt.platformTheme = "gtk";  
}
