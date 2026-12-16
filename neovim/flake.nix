{
  description = "Sakhollow Neovim-Custom Setup";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    #neovim-nightly-overlay.url = "github:nix-community/neovim-nightly-overlay";
    haskell-indent = {
      url = "github:itchyny/vim-haskell-indent";
      flake = false;
    };
  };

  outputs = inputs @ {
    self,
    nixpkgs,
    ...
  }: let
    supportedSystems = [
      "x86_64-linux"
      "aarch64-linux"
      "x86_64-darwin"
      "aarch64-darwin"
    ];

    forAllSystems = nixpkgs.lib.genAttrs supportedSystems;

    neovim-overlay = import ./nix/nvim-overlay.nix {inherit inputs;};

    pkgsFor = system:
      import nixpkgs {
        inherit system;
        overlays = [
          #inputs.neovim-nightly-overlay.overlays.default
          neovim-overlay
        ];
      };
  in {
    overlays.default = neovim-overlay;

    packages = forAllSystems (system: {
      default = (pkgsFor system).myNeovim;
    });

    devShells = forAllSystems (system: let
      pkgs = pkgsFor system;
    in {
      default = pkgs.mkShellNoCC {
        name = "nvim-devShell";
        buildInputs = with pkgs; [
          myNeovim
          fzf
          direnv
          ripgrep
          fd
          tree
        ];
      };
    });

    apps = forAllSystems (system: let
      pkgs = pkgsFor system;
    in {
      default = {
        type = "app";
        program = "${pkgs.myNeovim}/bin/nyanovim";
        meta = {
          description = "Custom Neovim by Ibossbabu";
          mainProgram = "nyanovim";
        };
      };
    });
  };
}
