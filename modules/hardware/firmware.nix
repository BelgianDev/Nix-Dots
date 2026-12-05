{ ... }: {

  flake.nixosModules.firmware = { ... }: {
    hardware.enableAllFirmware = true;
    services.fwupd.enable =  true;
  };
}