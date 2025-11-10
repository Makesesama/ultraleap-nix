{
  self,
  lib,
}:
{
  default = final: prev: {
    ultraleap-hand-tracking-service = final.callPackage ./packages/ultraleap-hand-tracking-service/package.nix { };

    ultraleap-hand-tracking-control-panel = final.callPackage ./packages/ultraleap-hand-tracking-control-panel/package.nix { };

    openxr-ultraleap-layer = final.callPackage ./packages/openxr-ultraleap-layer/package.nix { };

    # Extend Python package sets with Ultraleap Python bindings
    pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
      (python-final: python-prev: {
        leapc-cffi = python-final.callPackage ./packages/leapc-cffi/package.nix {
          ultraleap-hand-tracking-service = final.ultraleap-hand-tracking-service;
        };

        leapc-python-api = python-final.callPackage ./packages/leapc-python-api/package.nix {
          leapc_cffi = python-final.leapc-cffi;
        };
      })
    ];
  };
}
