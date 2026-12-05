{ ... }: {

  flake.nixosModules.fingerprint = { ... }: {
    services.fprintd.enable = true;

    security.pam.services =  {
      sudo.fprintAuth = true;
      polkit-1.fprintAuth = true;
      sddm.fprintAuth = true;
    };
  };
}