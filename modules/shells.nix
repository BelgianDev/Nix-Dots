{ ... }:
{
  perSystem = { pkgs, ... }:
    let
      # Wrap appimage-run to ensure libdecor is available inside the AppImage sandbox
      appimageRunner = pkgs.appimage-run.override {
        extraPkgs = pkgs: with pkgs; [
          libdecor
        ];
      };

      totkFhs = pkgs.buildFHSEnv {
        name = "totk-recomp-env";

        targetPkgs = pkgs: (with pkgs; [
          appimageRunner

          vulkan-loader
          vulkan-headers
          vulkan-tools
          mesa
          libGL
          wayland
          libxkbcommon
          libdecor

          fontconfig
          freetype
          dbus
          libunwind

          sdl3
          SDL2
          alsa-lib
          libpulseaudio
          ffmpeg
          zlib
          lz4
          fribidi

          libx11
          libxext
          libxrandr
          libxi
          libxcursor
          libxscrnsaver
          libxinerama
          libxrender
          libxfixes
          libxtst

          udev
          libevdev
          
          glibc
          gcc-unwrapped.lib
        ]);

        profile = ''
          echo "=========================================="
          echo " TotK PC Recompile Environment"
          echo "=========================================="
        '';

        runScript = "bash";
      };
    in
    {
      # `.env` turns the buildFHSEnv into a devShell compatible with `nix develop`
      devShells.totk = totkFhs.env;
    };
}