{ inputs, pkgs, lib, ... }:

let
  mkNixpkgsOverlay = { attrName, over, extraImportArgs ? { } }:
    _final: prev: {
      ${attrName} = import over ({
        system = prev.stdenv.hostPlatform.system;
        config.allowUnfree = true;
      } // extraImportArgs);
    };

  nixos-unstable-overlay = mkNixpkgsOverlay {
    attrName = "unstable";
    over = inputs.nixpkgs-unstable;
  };

  local-overlay = final: prev: {
    local = import ../pkgs {
      system = prev.stdenv.hostPlatform.system;
      pkgs = final;
    };
  };
in
{
  nixpkgs = {
    config.allowUnfree = true;
    overlays = [
      nixos-unstable-overlay
      local-overlay
      inputs.niri.overlays.niri
    ];
  };

  system.build.nixos-rebuild = lib.mkForce inputs.nixpkgs.legacyPackages.${pkgs.system}.nixos-rebuild-ng;

  nix = {
    settings.experimental-features = [ "nix-command" "flakes" ];

    registry = {
      stable.flake = inputs.nixpkgs;
      unstable.flake = inputs.nixpkgs-unstable;
    };

    nixPath = [
      "nixpkgs=${inputs.nixpkgs}"
      "unstable=${inputs.nixpkgs-unstable}"
    ];
  };
}
