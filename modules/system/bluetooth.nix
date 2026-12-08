{ self, inputs, ... }: {

  flake.nixosModules.bluetooth = { pkgs, ... }: {
    hardware.bluetooth = {
      enable = true;
      powerOnBoot = true;
      settings = {
        General = {
          # DBus
          Experimental = true;

          # Controller
          Privacy = "device";
          JustWorksRepairing = "always";
          Class = "0x000100";
          FastConnectable = true;
        };
      };
    };

    hardware.xpadneo.enable = true;
    hardware.xone.enable = true;
    hardware.steam-hardware.enable = true;

    environment.systemPackages = with pkgs; [
      playerctl
      bluetuith
    ];
  };
}