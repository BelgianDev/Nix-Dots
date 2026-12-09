{ inputs, ... }: {

  flake.homeModules.neovim = { config, lib, pkgs, ... }:
  with lib;

  let
    cfg = config.module.app.editor.neovim;
  in {
    imports = [
      inputs.nixvim.homeModules.nixvim
    ];

    options.module.app.editor.neovim = {
      enable = mkEnableOption "Enable Neovim";
    };

    config = mkIf cfg.enable {
      programs.nixvim = {
        enable = true;
        nixpkgs.useGlobalPackages = true;

	      opts = {
		      tabstop = 2;
		      shiftwidth = 2;
		      softtabstop = 2;
		      expandtab = true;
          number = true;
	      };

				highlightOverride = {
          Normal.bg = "none";
        };

        plugins = {
          neo-tree.enable = true;
          indent-blankline.enable = true;

          treesitter = {
            enable = true;
            nixvimInjections = true;
          };

          lsp = {
            enable = true;
            servers = {
              nixd.enable = true;
              yamlls.enable = true;
              taplo.enable = true;
              jsonls.enable = true;
            };
          };
        };

        extraPlugins = with pkgs.vimPlugins; [
          nvim-sops
        ];

        extraConfigLua = ''
          require("nvim_sops").setup({
            defaults = {
              ageKeyFile = "~/.config/sops/age/keys.txt"
            };
          });

          vim.api.nvim_create_user_command("SE", function() 
            vim.cmd("write")
            vim.cmd("SopsEncrypt")
          end, { desc = "Save file and encrypt with sops" })

          vim.api.nvim_create_user_command("SD", function ()
            vim.cmd("SopsDecrypt")
            vim.cmd("edit")
          end, { desc = "Decrypt sops file and open the decrypted file" })
        '';
      };
    };
  };
}
