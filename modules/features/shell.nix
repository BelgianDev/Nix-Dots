{ self, inputs, ... }: {

  flake.nixosModules.shell = { pkgs, lib, ... }: {
    programs.fish = {
      enable = true;
      package = self.packages.${pkgs.stdenv.hostPlatform.system}.fish;
    };
  };

  perSystem = { pkgs, lib, ... }: {
    packages.fish = inputs.wrapper-modules.wrappers.fish.wrap {
      inherit pkgs;

      configFile.content = ''
        status is-interactive; and begin
          set fish_greeting

          ${lib.getExe pkgs.zoxide} init fish | source
          ${lib.getExe pkgs.atuin} init fish | source
        end     
      '';
    };
  };
}