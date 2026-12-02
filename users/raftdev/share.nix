{ pkgs, config, ... }:

let
  mountOpts = [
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
in
{
  environment.systemPackages = with pkgs; [
    cifs-utils
  ];

  fileSystems."/mnt/nas" = {
    device = "//share.home.arpa/NAS";
    fsType = "cifs";
    options = mountOpts;
  };
}