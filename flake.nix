{
  description = "Script for pasting into tmux";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/8b27c1239e5c421a2bbc2c65d52e4a6fbf2ff296";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        haskellEnv = pkgs.haskell.packages.ghc96.ghcWithPackages (ps: [
          ps.streamly-core
          ps.streamly-process
        ]);
      in
      {
        packages.default = pkgs.stdenv.mkDerivation {
          pname = "tmux-paste";
          version = "0.1.0";
          src = ./.;

          buildInputs = [ haskellEnv ];

          buildPhase = ''
            ghc -O2 Main.hs -o tmux-paste
          '';

          installPhase = ''
            mkdir -p $out/bin
            cp tmux-paste $out/bin/
          '';
        };

        apps.default = {
          type = "app";
          program = "${self.packages.${system}.default}/bin/tmux-paste";
        };

        devShells.default = pkgs.mkShell {
          buildInputs = [
            pkgs.bazel_7
            pkgs.nix
          ];
          shellHook = ''
            exec fish
          '';
        };
      }
    );
}
