{ self, inputs, ... }: {

  flake.nixosModules.shell = { pkgs, lib, ... }: {
    programs.fish = {
      enable = true;
      package = pkgs.fish;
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

      # Tools
      git
      nano
      tree
      jq
      killall
      openssl
      caligula # Used to flash ISO
      btop

      # Files
      rclone
      rsync
      unzip
      zip
      xz
      p7zip
      termscp

      # Networking
      ipcalc
      iperf
      arping
      dig

      # Wireless networking tools
      wavemon
      wirelesstools

      # Media
      yt-dlp

      # Random stuff
      pipes-rs
      figlet
      cowsay
      cmatrix
      cbonsai
      pfetch-rs
      fastfetch
      cava
    ];
  };
}