{ self, inputs, ... }: {

  flake.nixosModules.laptopHardware = { lib, modulesPath, config, ... }: {
    imports = [ 
      (modulesPath + "/installer/scan/not-detected.nix")

      # Hardware modules
      self.nixosModules.amdGPU
      self.nixosModules.fingerprint
      self.nixosModules.firmware
      self.nixosModules.power
      self.nixosModules.ssd
    ];

    boot.initrd.availableKernelModules = [ "nvme" "xhci_pci_renesas" "xhci_pci" "usb_storage" "sd_mod" "rtsx_pci_sdmmc" ];
    boot.initrd.kernelModules = [ ];
    boot.kernelModules = [ "kvm-amd" ];
    boot.extraModulePackages = [ ];

    fileSystems."/" =
      { device = "/dev/disk/by-uuid/bb9b123c-e858-4f9b-b858-ada0fc5a8f04";
        fsType = "btrfs";
      };

    fileSystems."/home" =
      { device = "/dev/disk/by-uuid/bb9b123c-e858-4f9b-b858-ada0fc5a8f04";
        fsType = "btrfs";
        options = [ "subvol=home" ];
      };

    fileSystems."/nix" =
      { device = "/dev/disk/by-uuid/bb9b123c-e858-4f9b-b858-ada0fc5a8f04";
        fsType = "btrfs";
        options = [ "subvol=nix" ];
      };

    fileSystems."/boot" =
      { device = "/dev/disk/by-uuid/8E5D-C316";
        fsType = "vfat";
        options = [ "fmask=0077" "dmask=0077" ];
      };

    swapDevices =
      [ { device = "/dev/disk/by-uuid/8a807928-a8ce-490f-8ba4-e7cf225a0851"; }
      ];

    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
    hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
  };
}