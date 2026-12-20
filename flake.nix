{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-26.11/nixexprs.tar.zst";
    asep5k = {
      url = "github:Asep5K/nur-packages";
      inputs.nixpkgs.follows = "nixpkgs";
    };

  };
  outputs =
    inputs@{ nixpkgs, ... }:
    {
      nixosConfigurations = {
        myIso = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };
          modules = [
            ./hosts/isoimage/configuration.nix
          ];
        };
      };
    };
}
