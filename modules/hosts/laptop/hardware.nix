{ self, inputs, ... }: {

  flake.nixosModules.laptopHardware = { lib, modulesPath, config, ... }: {
    imports = [ 
      (modulesPath + "/installer/scan/not-detected.nix")

      # Hardware modules
      self.nixosModules.amdGPU
      self.nixosModules.firmware
      self.nixosModules.power
      self.nixosModules.ssd
    ];

    boot.initrd.availableKernelModules = [ "nvme" "xhci_pci_renesas" "xhci_pci" "usb_storage" "sd_mod" "rtsx_pci_sdmmc" ];
    boot.initrd.kernelModules = [ ];
    boot.kernelModules = [ "kvm-amd" ];
    boot.extraModulePackages = [ ];

    fileSystems."/" =
      { device = "/dev/disk/by-uuid/6345bee5-ede5-484d-b882-2be5348c683c";
        fsType = "btrfs";
      };

    fileSystems."/home" =
      { device = "/dev/disk/by-uuid/6345bee5-ede5-484d-b882-2be5348c683c";
        fsType = "btrfs";
        options = [ "subvol=home" ];
      };

    fileSystems."/nix" =
      { device = "/dev/disk/by-uuid/6345bee5-ede5-484d-b882-2be5348c683c";
        fsType = "btrfs";
        options = [ "subvol=nix" ];
      };

    fileSystems."/boot" =
      { device = "/dev/disk/by-uuid/E11A-AA3B";
        fsType = "vfat";
        options = [ "fmask=0077" "dmask=0077" ];
      };

    swapDevices =
      [ { device = "/dev/disk/by-uuid/a966038c-06c4-4f07-a92b-b22caa929e93"; }
      ];

    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
    hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
  };
}