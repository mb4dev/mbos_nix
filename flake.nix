{
    description = "Flake mbos";

    inputs = {
        nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
        import-tree.url = "github:denful/import-tree";
    };

    outputs = inputs@{ self, nixpkgs, import-tree, ...} : {
        nixosConfigurations."mbos-pc" = nixpkgs.lib.nixosSystem{
            system = "x86_64-linux";
            specialArgs = { inherit self inputs; };
            modules = [
                ./hosts/mbos-pc/configuration.nix

                (import-tree ./modules)
            ];
        };
    };


}
