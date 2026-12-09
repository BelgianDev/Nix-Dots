{ ... }: {

  flake.nixosModules.disks = { pkgs, ... }: {
    services = {
      udisks2.enable = true;
      devmon.enable = true;
      #gvfs.enable = true;
    };

    environment.systemPackages = with pkgs; [
      ntfs3g
    ];
  };
}
