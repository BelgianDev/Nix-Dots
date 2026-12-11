{ self, inputs, ... }: {

  flake.nixosModules.nix = { ... }: {
    nix.settings.experimental-features = [ "nix-command" "flakes" ];

    nixpkgs.config = {
      allowUnfree = true;
      permittedInsecurePackages = [
        "clion-2026.2.4.1" # TODO: Seriously consider changing editors
      ];
    };
  };
}
