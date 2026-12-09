{ self, inputs, ... }: {

  flake.nixosModules.homeManager = { pkgs, config, ... }: {
    imports = [
      inputs.home-manager.nixosModules.default
    ];

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      extraSpecialArgs = {
        systemConfig = config;
      };

      backupFileExtension = "bak";
    };    
  };
}