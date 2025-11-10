# Usage in your NixOS configuration:

``` nix
  {
    inputs = {
      nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
      ultraleap-packages = {
        url = "github:Makesesama/ultraleap-nix";
      };
    };

    outputs = { nixpkgs, ultraleap-packages, ... }: {
      nixosConfigurations.yourHostname = nixpkgs.lib.nixosSystem {
        modules = [
          # Apply the overlay
          { nixpkgs.overlays = [ ultraleap-packages.overlays.default ]; }

          # Import the NixOS module
          ultraleap-packages.nixosModules.default

          # Your configuration
          {
            services.ultraleap.enable = true;
          }
        ];
      };
    };
  }
```

Thanks to the people involved in https://github.com/NixOS/nixpkgs/pull/310138
