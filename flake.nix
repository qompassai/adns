# adns — Go DNS client library — reproducible dev environment via Nix flake.
#
# - `nix develop`      -> dev shell with the pinned toolchain for this
#                         repo's stack (inputs pinned in flake.lock)
# - `nix flake check`  -> evaluates the shell (the hermetic gate this
#                         stack supports today)
#
# Estate pins: nixpkgs is pinned to the same revision across the estate
# (proven by phlow's flake.lock, 2026-12-02).
# Form: devShell only. Go module builds fetch modules from the
# proxy at build time; a sandboxed package needs a vendored module
# tree (go mod vendor) committed to the repo first. The devShell pins
# the toolchain today; the package build is the follow-on.
{
  description = "adns — Go DNS client library";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/7a0f122f5090cf4c2ade2a13a0e229d4e19ba71f";
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      devShell = pkgs.mkShell {
        packages = with pkgs; [
          go
        ];
      };
    in
    {
      devShells.${system}.default = devShell;

      checks.${system}.devShell = devShell;
    };
}
