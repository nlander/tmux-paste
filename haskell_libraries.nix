let pkgs = import <nixpkgs> {};
in {
  haskellPackages = {
    ghc = pkgs.haskell.packages.ghc966.ghcWithPackages (ps: [
      ps.streamly-core
      ps.streamly-process
    ]);
  };
  inherit (pkgs) python3 gcc stdenv;
}
