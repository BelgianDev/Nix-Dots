{ self, inputs, ... }: {

  flake.nixosModules.vmHardware = { lib, modulesPath, ... }: {
    imports =
      [ (modulesPath + "/profiles/qemu-guest.nix")
      ];

    boot.initrd.availableKernelModules = [ "ahci" "xhci_pci" "virtio_pci" "sr_mod" "virtio_blk" ];
    boot.initrd.kernelModules = [ ];
    boot.kernelModules = [ "kvm-amd" ];
    boot.extraModulePackages = [ ];

    fileSystems."/" =
      { device = "/dev/disk/by-uuid/2ef58a64-d2a7-499e-9e7d-393626fe022f";
        fsType = "btrfs";
      };

    fileSystems."/home" =
      { device = "/dev/disk/by-uuid/2ef58a64-d2a7-499e-9e7d-393626fe022f";
        fsType = "btrfs";
        options = [ "subvol=home" ];
      };

    fileSystems."/nix" =
      { device = "/dev/disk/by-uuid/2ef58a64-d2a7-499e-9e7d-393626fe022f";
        fsType = "btrfs";
        options = [ "subvol=nix" ];
      };

    swapDevices =
      [ { device = "/dev/disk/by-uuid/0540d713-7e41-43e5-9469-e8c754283f0b"; }
      ];

    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  };

}