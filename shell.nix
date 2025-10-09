
{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  buildInputs = with pkgs; [
    cabal-install
    ghc
    haskell-language-server
    hlint
  ];
}
