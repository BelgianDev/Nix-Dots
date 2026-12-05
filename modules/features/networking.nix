{ self, inputs, ...}: {

  flake.nixosModules.networking = { pkgs, lib, config, ... }: 

  with lib;  
    
  let 
    cfg = config.module.networking;
  in 
  {
    imports = [
      inputs.sops.nixosModules.sops
    ];

    options.module.networking = {
      hostname = mkOption {
        type = types.str;
        default = null;
        description = "System Hostname";
      };

      wireguard = mkOption {
        description = "WireGuard tunnel configuration";
        default = {};
        type = types.submodule {
          options = {
            enable = mkOption {
              type = types.bool;
              default = (config.module.secrets.wireguard or null) != null;
              description = "Whether to enable the WireGuard tunnel";
            };

            address = mkOption {
              type = types.nullOr types.str;
              default = null;
              description = "IP of this machine on the VPN network (e.g., 10.100.0.2/24)";
            };
          };
        };
      };
    };

    config = {
      networking = {
        hostName = cfg.hostname;
        domain = "home.arpa";
        useNetworkd = false;

        nameservers = [
          "1.1.1.1"
          "1.0.0.1"
          "9.9.9.9"
        ];

        networkmanager = {
          enable = true;
          ensureProfiles.profiles = {
            wg-router = mkIf (cfg.wireguard.enable) {
              type = "wireguard";
              interfaceName = "wg0";

              ip = cfg.wireguard.address;
              privateKeyFile = config.sops.secrets.wireguard.path;

              peers = [
                {
                  publicKey = "DP8MXft57B4QtA6H3A06aGEHBnCIPV6dRiBqX986OUY=";
                  allowedIPs = [ "192.168.0.0/16" "10.10.2.0/24" ];
                  endpoint = "vpn.raftdev.com:51821";
                  persistentKeepalive = 25;
                }
              ];
            };
          };
        };
      };
    };
  };
}
