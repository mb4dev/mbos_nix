{pkgs, lib, ...}:
{

    # === Locale ===

    time.timeZone = "Europe/Rome";

    i18n = {
        defaultLocale = "it_IT.UTF-8";

        extraLocaleSettings = {
        LC_ADDRESS = "it_IT.UTF-8";
        LC_IDENTIFICATION = "it_IT.UTF-8";
        LC_MEASUREMENT = "it_IT.UTF-8";
        LC_MONETARY = "it_IT.UTF-8";
        LC_NAME = "it_IT.UTF-8";
        LC_NUMERIC = "it_IT.UTF-8";
        LC_PAPER = "it_IT.UTF-8";
        LC_TELEPHONE = "it_IT.UTF-8";
        LC_TIME = "it_IT.UTF-8";
        };
    };

    # === Font ===  

    fonts.packages = with pkgs; [
        nerd-fonts.jetbrains-mono
        noto-fonts
        noto-fonts-color-emoji
    ];


    # === Utente ===
    programs.fish.enable = true;

    users.users.matteo = {
        isNormalUser = true;
        home = "/home/matteo";

        initialPassword = "matteo";

        extraGroups = [
            "wheel"
            "networkmanager"
            "docker"
        ];

        shell = pkgs.fish;
    };

    # === Networking ===

    networking = {
        hostName = "mbos-pc";
        networkmanager.enable = true;
    };

    # === Tastiera italiana ===
    console.keyMap = "it";
    services.xserver.xkb.layout = "it";

    hardware.bluetooth.enable = true;


    services.power-profiles-daemon.enable = true;
    services.upower.enable = true;

    nixpkgs.config.allowUnfree = true;


    # === Garbage Collector ===
    
    #nix.gc = {
    #    automatic = true; 
    #    dates = "weekly";
    #    options = "--delete-generations 7d";
    #};
    #
    
    # https://github.com/nix-community/nh
    programs.nh = {
      enable = true;
      flake = "/home/matteo/mbos_nix/";
      clean = {
        enable = true;
        dates = "daily";
        extraArgs = "--keep 3";
      };
    };
}

