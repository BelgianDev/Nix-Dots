{ ... }: {

  flake.nixosModules.ssd = { ... }: {
    services.fstrim.enable = true;
  };
}