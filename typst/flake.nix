{
  description = "Typst environment with custom Neovim";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    neovim-config.url = "path:../"; # Points to your top-level Neovim flake
  };

  outputs = { self, nixpkgs, neovim-config }:
    let
      system = "x86_64-linux"; # Adjust to "aarch64-darwin" if on Apple Silicon Mac
      pkgs = nixpkgs.legacyPackages.${system};

      # Custom Neovim from parent flake
      myNeovim = neovim-config.packages.${system}.default;
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        buildInputs = [
          myNeovim
					pkgs.typst
					pkgs.tinymist
					pkgs.typstyle
        ];

        shellHook = ''
          echo "typst development shell ready!"
        '';
      };
    };
}
