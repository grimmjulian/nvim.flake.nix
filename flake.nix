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
        catppuccin-nvim

        treesitter
        lazydev-nvim

        vim-fugitive
        gitsigns-nvim

        telescope-nvim
        plenary-nvim
        oil-nvim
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

      # Copy .config into $out, creating $out/isolated-nvim properly
      configDir = pkgs.runCommand "isolated-nvim-config" { } ''
        mkdir -p $out/isolated-nvim
        cp -r ${./.config}/* $out/isolated-nvim/
      '';

      # Build a custom packpath so Neovim loads all Nix-managed plugins
      packDir = pkgs.symlinkJoin {
        name = "nvim-packpath";
        paths = plugins;
      };

      cleanNvim = pkgs.writeShellScriptBin "nvim" ''
        # We only isolate runtime data/state/cache, NOT XDG_CONFIG_HOME!
        export XDG_DATA_HOME="/tmp/isolated-nvim/data"
        export XDG_STATE_HOME="/tmp/isolated-nvim/state"
        export XDG_CACHE_HOME="/tmp/isolated-nvim/cache"

        export PATH="${extraBins}/bin:$PATH"

        # Prepend both our Nix plugins AND our Nix store lua/config into Neovim's runtime path
        exec ${neovim}/bin/nvim \
          -u "${configDir}/isolated-nvim/init.lua" \
          --cmd "set packpath^=${packDir}" \
          --cmd "set rtp^=${packDir}" \
          --cmd "set rtp^=${configDir}/isolated-nvim" \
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
