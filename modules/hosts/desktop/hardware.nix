{ self, inputs, ... }: {

  flake.nixosModules.desktopHardware = { lib, modulesPath, config, ... }: {
    imports = [
      (modulesPath + "/installer/scan/not-detected.nix")

      # Hardware modules
      self.nixosModules.amdGPU
      self.nixosModules.firmware
      self.nixosModules.ssd
    ];

    boot.initrd.availableKernelModules = [ "nvme" "xhci_pci" "ahci" "usbhid" "usb_storage" "sd_mod" ];
    boot.initrd.kernelModules = [ ];
    boot.kernelModules = [ "kvm-amd" ];
    boot.extraModulePackages = [ ];

    fileSystems."/" =
      { device = "/dev/disk/by-uuid/19d4fd58-1c62-4ba1-bdc1-488afafb3cd8";
        fsType = "btrfs";
      };

    fileSystems."/home" =
      { device = "/dev/disk/by-uuid/19d4fd58-1c62-4ba1-bdc1-488afafb3cd8";
        fsType = "btrfs";
        options = [ "subvol=home" ];
      };

    fileSystems."/nix" =
      { device = "/dev/disk/by-uuid/19d4fd58-1c62-4ba1-bdc1-488afafb3cd8";
        fsType = "btrfs";
        options = [ "subvol=nix" ];
      };

    fileSystems."/boot" =
      { device = "/dev/disk/by-uuid/E8A2-CC86";
        fsType = "vfat";
        options = [ "fmask=0077" "dmask=0077" ];
      };

    swapDevices =
      [ { device = "/dev/disk/by-uuid/95fb4801-f4e2-42d6-abe1-ef748abc73d3"; }
      ];

    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
    hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
  };

}
