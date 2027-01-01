{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    neovim git gcc ripgrep fd lazygit tree-sitter
  ];

  fonts.packages = [ pkgs.nerd-fonts.jetbrains-mono ];

  programs.nix-ld.enable = true;
}
