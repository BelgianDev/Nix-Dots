{ self, inputs, ... }: {

  flake.nixosModules.commonGPU = { pkgs, config, ... }: {
    hardware.graphics = {
      enable = true;
      enable32Bit = true;
    };

  };
}