{ self, inputs, ... }: {

  flake.nixosModules.amdGPU = { pkgs, config, ... }: {
    imports = [
      self.nixosModules.commonGPU
    ];

    hardware.amdgpu = {
      initrd.enable = true; # Fixes a lot of flickering at boot time
      opencl.enable = true;
    };

    environment.systemPackages = with pkgs; [
      amdgpu_top
      nvtopPackages.amd
    ];
  };
}