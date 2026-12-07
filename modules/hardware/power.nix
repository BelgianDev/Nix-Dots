{ ... }: {
  flake.nixosModules.power = { ... }: {
    services.thermald.enable = true;
    services.power-profiles-daemon.enable = true;

    services.upower = {
      percentageLow = 20;
      percentageCritical = 5;
      allowRiskyCriticalPowerAction = true;
      criticalPowerAction = "Ignore";
    };
  };
}