{
  description = "Isolated Neovim Flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      neovim = pkgs.neovim-unwrapped;

      treesitterGrammars = with pkgs.vimPlugins.nvim-treesitter-parsers; [
        lua
        luadoc
        vim
        vimdoc
        markdown
        yaml
        toml
        nix
        bash
        r
        typst
      ];

      treesitter = pkgs.vimPlugins.nvim-treesitter.withPlugins (_: treesitterGrammars);

      plugins = with pkgs.vimPlugins; [
        catppuccin-nvim

        treesitter
        lazydev-nvim

        vim-fugitive
        gitsigns-nvim

        telescope-nvim
        plenary-nvim
        oil-nvim

        typst-preview-nvim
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

      configDir = pkgs.runCommand "isolated-nvim-config" { } ''
        mkdir -p $out/isolated-nvim
        cp -r ${./config}/* $out/isolated-nvim/
      '';

      packDir = pkgs.symlinkJoin {
        name = "nvim-packpath";
        paths = plugins;
      };

      # FIX: Join the plugins AND treesitter dependencies (parser .so files) into a single rtp target
      rtpDir = pkgs.symlinkJoin {
        name = "nvim-rtp";
        paths = [ packDir ] ++ treesitter.dependencies;
      };

      cleanNvim = pkgs.writeShellScriptBin "nvim" ''
        export XDG_DATA_HOME="/tmp/isolated-nvim/data"
        export XDG_STATE_HOME="/tmp/isolated-nvim/state"
        export XDG_CACHE_HOME="/tmp/isolated-nvim/cache"

        export PATH="${extraBins}/bin:$PATH"

        exec ${neovim}/bin/nvim \
          --cmd "set packpath=${packDir}" \
          --cmd "set rtp^=${rtpDir}" \
          --cmd "set rtp^=${configDir}/isolated-nvim" \
          -u "${configDir}/isolated-nvim/init.lua" \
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
