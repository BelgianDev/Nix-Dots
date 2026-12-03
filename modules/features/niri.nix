{ self, inputs, ... }: {

  perSystem = { pkgs, lib, ... }: {
    packages.niri = inputs.wrapper-modules.wrappers.niri.wrap {
      inherit pkgs;

      settings = {
        input = {
          keyboard = {
            xkb = {
              layout = "be";
              model = "pc104";
            };
          };
        };

        layout.gaps = 5;

        binds = {
          "Mod+R".spawn-sh = lib.getExe pkgs.alacritty;
          "Mod+Q".close-window = _: {};
        };
      };
    };
  };
}