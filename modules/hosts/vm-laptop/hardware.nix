{ self, inputs, ... }: {

  flake.nixosModules.vmLaptopHardware = { lib, modulesPath, ... }: {
    imports =
      [ (modulesPath + "/profiles/qemu-guest.nix")
      ];

    boot.initrd.availableKernelModules = [ "ahci" "xhci_pci" "virtio_pci" "sr_mod" "virtio_blk" ];
    boot.initrd.kernelModules = [ ];
    boot.kernelModules = [ "kvm-amd" ];
    boot.extraModulePackages = [ ];

    fileSystems."/" =
      { device = "/dev/disk/by-uuid/847bd724-63a7-4fdc-80e8-00b96c53ca46";
        fsType = "btrfs";
      };

    fileSystems."/home" =
      { device = "/dev/disk/by-uuid/847bd724-63a7-4fdc-80e8-00b96c53ca46";
        fsType = "btrfs";
        options = [ "subvol=home" ];
      };

    fileSystems."/nix" =
      { device = "/dev/disk/by-uuid/847bd724-63a7-4fdc-80e8-00b96c53ca46";
        fsType = "btrfs";
        options = [ "subvol=nix" ];
      };

    swapDevices =
      [ { device = "/dev/disk/by-uuid/1599fb85-70ac-49b3-9cab-1b1aa4e3204a"; }
      ];

    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  };

}