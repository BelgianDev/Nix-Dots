{ ... }: {

  flake.nixosModules.kernel = { lib, ... }: {
    
    # Kernel Tuning - Intelij Profiler
    boot.kernel.sysctl."kernel.perf_event_paranoid" = -1;
    boot.kernel.sysctl."kernel.kptr_restrict" = lib.mkForce 0;
  };
}