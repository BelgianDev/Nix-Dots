{ self, inputs, ... }: {

  flake.nixosModules.shell = { pkgs, ... }: {
    programs.fish = {
      enable = true;
      package = self.packages.${pkgs.stdenv.hostPlatform.system}.fish;
    };

    environment.systemPackages = with pkgs; [
      atuin
      zoxide
    ];
  };

  perSystem = { pkgs, lib, ... }: {
    packages.fish = inputs.wrapper-modules.wrappers.fish.wrap {
      inherit pkgs;

      configFile.content = ''
        status is-interactive; and begin
          set fish_greeting

          ${lib.getExe pkgs.pfetch-rs}

          ${lib.getExe pkgs.zoxide} init fish | source
          ${lib.getExe pkgs.atuin} init fish | source
        end     
      '';
    };
  };
}