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
      { device = "/dev/disk/by-uuid/aaacbd8f-d86f-427d-9983-17d48248996f";
        fsType = "btrfs";
        options = [ "subvol=@" ];
      };

    fileSystems."/boot" =
      { device = "/dev/disk/by-uuid/B444-BB43";
        fsType = "vfat";
        options = [ "fmask=0077" "dmask=0077" ];
      };

    swapDevices =
      [ { device = "/dev/disk/by-uuid/0e33fdca-30df-4056-9775-2b8080694f91"; }
      ];
  
    # Enables DHCP on each ethernet and wireless interface. In case of scripted networking
    # (the default) this is the recommended approach. When using systemd-networkd it's
    # still possible to use this option, but it's recommended to use it in conjunction
    # with explicit per-interface declarations with `networking.interfaces.<interface>.useDHCP`.
    networking.useDHCP = lib.mkDefault true;
    # networking.interfaces.enp8s0.useDHCP = lib.mkDefault true;
    # networking.interfaces.wlp7s0.useDHCP = lib.mkDefault true;

    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
    hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
  };

}