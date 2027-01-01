{ pkgs, ... }: {
    environment.systemPackages = with pkgs; [
        kitty
        starship
        lazygit
        yazi
        bat
        eza
        ripgrep
        fd
        #fzf
        #jq
        #yq
        #gh
    ];
}
