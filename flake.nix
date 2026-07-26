{
  description = "Isolated Neovim Flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux"; # Adjust if needed (e.g. aarch64-darwin)
      pkgs = nixpkgs.legacyPackages.${system};
      neovim = pkgs.neovim-unwrapped;

      treesitterGrammars = with pkgs.vimPlugins.nvim-treesitter-parsers; [
        lua
        luadoc
        vim
        vimdoc
        markdown
        yaml
        r
      ];

      treesitter = pkgs.vimPlugins.nvim-treesitter.withPlugins (_: treesitterGrammars);

      # 1. Define required Neovim plugins from Nixpkgs
      plugins = with pkgs.vimPlugins; [
        treesitter
        catppuccin-nvim
        lazydev-nvim
        vim-fugitive
        gitsigns-nvim
      ];

      extraTools = with pkgs; [
        ripgrep
        wl-clipboard
        xclip
      ];

      extraBins = pkgs.symlinkJoin {
        name = "nvim-extra-tools";
        paths = extraTools;
      };

      # Bundle the .config folder into the Nix store
      configDir = pkgs.stdenv.mkDerivation {
        name = "isolated-nvim-config";
        src = ./.config;
        dontUnpack = true;
        installPhase = ''
          mkdir -p $out/isolated-nvim
          cp -r $src/* $out/isolated-nvim/
        '';
      };

      # Build a custom packpath so Neovim loads all Nix-managed plugins
      packDir = pkgs.symlinkJoin {
        name = "nvim-packpath";
        paths = plugins;
      };

      cleanNvim = pkgs.writeShellScriptBin "nvim" ''
                # Set runtime paths
                export XDG_CONFIG_HOME="${configDir}"
                export NVIM_APPNAME="isolated-nvim"
                export XDG_DATA_HOME="/tmp/isolated-nvim/data"
                export XDG_STATE_HOME="/tmp/isolated-nvim/state"
                export XDG_CACHE_HOME="/tmp/isolated-nvim/cache"

        	export PATH="${extraBins}/bin:$PATH"

                # Pass packpath so Nix plugins are loaded into Neovim's runtime
                exec ${neovim}/bin/nvim \
                  --cmd "set packpath^=${packDir}" \
                  --cmd "set rtp^=${packDir}" \
                  "$@"
      '';
    in
    {
      packages.${system}.default = cleanNvim;

      apps.${system}.default = {
        type = "app";
        program = "${cleanNvim}/bin/nvim";
      };

      devShells.${system}.default = pkgs.mkShell {
        buildInputs = [
          cleanNvim
          pkgs.lua-language-server
          pkgs.stylua
          pkgs.nil
          pkgs.nixfmt
        ];
      };
    };
}
