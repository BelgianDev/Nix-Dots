{ self, inputs, ... }: {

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
        type = types.nullOr types.str;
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

    config = mkMerge [
      {
        environment.systemPackages = with pkgs; [
          wireguard-tools
        ];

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
            ensureProfiles.profiles = optionalAttrs cfg.wireguard.enable {
              wg-router = {
                connection = {
                  id = "wg-router";
                  type = "wireguard";
                  interface-name = "wg0";
                  autoconnect = true;
                };

                wireguard = {
                  private-key-file = config.sops.secrets.wireguard.path;
                };

                "wireguard-peer.DP8MXft57B4QtA6H3A06aGEHBnCIPV6dRiBqX986OUY=" = {
                  endpoint = "vpn.raftdev.com:51821";
                  allowed-ips = "192.168.0.0/16;10.10.2.0/24;";
                  persistent-keepalive = 25;
                };

                ipv4 = {
                  method = "manual";
                  address1 = cfg.wireguard.address;
                };

                ipv6 = {
                  method = "disabled";
                };
              };
            };
          };
        };
      }

      (mkIf cfg.wireguard.enable {
        assertions = [
          {
            assertion = cfg.wireguard.address != null;
            message = "module.networking.wireguard.address must be set when module.networking.wireguard.enable is true.";
          }
        ];

        systemd.services.wg-router-secret = {
          description = "Set WireGuard private key on wg-router NetworkManager profile";
          after = [ "sops-nix.service" "NetworkManager.service" ];
          wants = [ "NetworkManager.service" ];
          wantedBy = [ "multi-user.target" ];
          serviceConfig = {
            Type = "oneshot";
            RemainAfterExit = true;
          };
          script = ''
            key="$(${pkgs.coreutils}/bin/tr -d '[:space:]' < ${config.sops.secrets.wireguard.path})"
            ${pkgs.networkmanager}/bin/nmcli connection modify wg-router \
              wireguard.private-key "$key" \
              wireguard.private-key-flags 0
          '';
        };
      })
    ];
  };
}