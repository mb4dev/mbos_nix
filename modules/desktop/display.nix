{
  services.xserver.enable = true;

  # SDDM 
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
    # theme = "sugar-candy"; 
  };

  # Pacchetti per il tema SDDM 
#   environment.systemPackages = with pkgs; [
#     qt6.qtsvg
#     qt6.qtvirtualkeyboard
#     qt6.qtmultimedia
#     qt6.qtimageformats
#   ];
}