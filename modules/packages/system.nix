{ pkgs, ... }: {
    environment.systemPackages = with pkgs; [
        noctalia
        git   
        firefox 
        fastfetch
        openssl
        zip
        unzip
        vscode
        opencode
    ];
}
