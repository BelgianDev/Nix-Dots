{ ... }: {

  flake.nixosModules.kernel = { lib, pkgs, ... }: {
    
    # Kernel Tuning - Intelij Profiler
    boot.kernel.sysctl."kernel.perf_event_paranoid" = -1;
    boot.kernel.sysctl."kernel.kptr_restrict" = lib.mkForce 0;

    # Required for platformIO, even if not enabled good to have
    services.udev.packages = with pkgs; [ platformio-core.udev];
  };
}