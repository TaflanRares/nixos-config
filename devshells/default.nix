{ pkgs }:

let
  python = import ./python.nix { inherit pkgs; };
in
{
  default = python;
  inherit python;
  rust = import ./rust.nix { inherit pkgs; };
}
