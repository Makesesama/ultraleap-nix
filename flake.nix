{
  description = "A basic flake that provides ultraleap related packages.";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs =
    {
      self,
      nixpkgs,
      ...
    }:
    let
      inherit (nixpkgs) lib;
    in
    {
      overlays = import ./nix/overlays.nix {
        inherit
          self
          lib
          ;
      };

      nixosModules = {
        default = import ./nix/modules/ultraleap.nix;
        ultraleap = import ./nix/modules/ultraleap.nix;
      };
    };
}
