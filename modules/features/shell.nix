{ self, inputs, ... }: {

  flake.nixosModules.shell = { pkgs, lib, ... }: {
    programs.fish = {
      enable = true;
      package = self.packages.${pkgs.stdenv.hostPlatform.system}.fish;
      shellInit = ''
        set fish_greeting

        ${lib.getExe pkgs.pfetch-rs}

        ${lib.getExe pkgs.zoxide} init fish | source
        ${lib.getExe pkgs.atuin} init fish | source
      '';
    };

    environment.systemPackages = with pkgs; [
      atuin
      zoxide
    ];
  };
}