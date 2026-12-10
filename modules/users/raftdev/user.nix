{ self, ... }: {
  flake.nixosModules.userRaftDev = { pkgs, config, ... }: {
     users.users."raftdev" = {
      isNormalUser = true;
      description = "RaftDev";
      extraGroups = [ "networkmanager" "wheel" "docker" "libvirtd" "wireshark" "dialout" ];
      shell = pkgs.fish;
      hashedPasswordFile = config.sops.secrets.raftdev-password.path;

      openssh.authorizedKeys.keys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKv1p47k2fvfXxTOaJWTYs0+b2ulgTUcItnyinmCRo3t raftdev@laptop"
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIExUPJEwjD0+7/GpI0tKxZx8xBfwH+YoTPR9ZXSbLkM0 raftdev@desktop"
      ];
    };

    # Nas Share
    environment.systemPackages = with pkgs; [
      cifs-utils
    ];

    fileSystems."/mnt/nas" = {
      device = "//share.home.arpa/NAS";
      fsType = "cifs";
      options = [
        "x-systemd.automount"
        "nofail"
        "_netdev"
        "x-systemd.mount-timeout=5s"
        "x-systemd.device-timeout=5s"
        "x-systemd.idle-timeout=60"
        "credentials=${config.sops.templates."truenas-nas-share-credentials".path}"
        "file_mode=0666"
        "dir_mode=0777"
        "iocharset=utf8"
      ];
    };
  };
}
