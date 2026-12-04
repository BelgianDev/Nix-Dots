{ self, ... }: {

  flake.nixosModules.users = { ... }: {
    imports = [
      self.nixosModules.userRaftDev
    ];
  };
}
