{ ... }: {

  flake.nixosModules.audio = { ... }: {
    hardware.pulseaudio.enable = false; # Disabling pulseaudio itself, pipewire can talk with pulseaudio apps.

    security.rtkit.enable = true;
    services.pipewire = {
      enable =  true;
      pulse.enable = true;
      jack.enable = true;

      alsa = {
        enable = true;
        support32Bit = true;
      };
    };

    wireplumber.extraConfig."10-bluez" = {
      "wireplumber.settings" = {
        "bluetooth.autoswitch-to-headset-profile" = false; # Prevent the headphone to go in bad quality mode
      };

      "monitor.bluez.properties" = {
        "bluez5.roles" = [ # High quality audio
          "a2dp_sink"
          "a2dp_source"
        ];
        "bluez5.enable-sbc-xq" = true;
        "bluez5.enable-hw-volume" = true;
      };
    };

    # Disable camera
    wireplumber.extraConfig."10-disable-camera" = {
      "wireplumber.profiles" = {
        main."monitor.libcamera" = "disabled";
      };
    };
  };
}