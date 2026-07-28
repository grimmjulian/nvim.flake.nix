{
  description = "R development environment with custom Neovim";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    neovim-config.url = "path:../"; # Points to your top-level Neovim flake
  };

  outputs = { self, nixpkgs, neovim-config }:
    let
      system = "x86_64-linux"; # Adjust to "aarch64-darwin" if on Apple Silicon Mac
      pkgs = nixpkgs.legacyPackages.${system};

      # Standard R environment with CRAN packages & LSP
      myR = pkgs.rWrapper.override {
        packages = with pkgs.rPackages; [
          languageserver
          ggplot2
          dplyr
        ];
      };

      # Custom Neovim from parent flake
      myNeovim = neovim-config.packages.${system}.default;
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        buildInputs = [
          myR
          myNeovim
          pkgs.air-formatter
          pkgs.jarl
        ];

        shellHook = ''
          echo "R development shell ready!"
        '';
      };
    };
}
