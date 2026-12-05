{ ... }: {

  flake.nixosModules.fingerprint = { ... }: {
    services.fprintd.enable = true;
    security.pam.services = {
      sddm.fprintAuth = false; # Biometrics Auth is broken in sddm (https://github.com/sddm/sddm/pull/1220)
    };
  };
}