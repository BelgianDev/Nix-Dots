{ ... }: {
  flake.nixosModules.power = { ... }: {
    services.thermald.enable = true;
    services.power-profiles-daemon.enable = true;

    services.upower = {
      allowRiskyCriticalPowerAction = true;
      criticalPowerAction = "Ignore";
    };
  };
}