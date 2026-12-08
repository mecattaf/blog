{
  description = "mecattaf.dev, generated with mmdoc";

  inputs = {
    mmdoc.url = "github:ryantm/mmdoc";
    nixpkgs.follows = "mmdoc/nixpkgs";
    systems.follows = "mmdoc/systems";
  };

  outputs = {
    mmdoc,
    nixpkgs,
    systems,
    ...
  }: let
    eachSystem = nixpkgs.lib.genAttrs (import systems);

    # mmdoc 1.0 is a dependency-free Meson C project. Upstream packages it with
    # drvc (dynamic derivations) since 2026-11-29, which cannot be called with
    # pkgsStatic; a plain Meson build works on stable Nix and gives the same
    # recipe for the native and the static binary.
    mkMmdoc = pkgs:
      pkgs.stdenv.mkDerivation {
        pname = "mmdoc";
        version = mmdoc.shortRev or "dirty";
        src = mmdoc;
        nativeBuildInputs = [pkgs.buildPackages.meson pkgs.buildPackages.ninja];
        mesonBuildType = "release";
        meta.mainProgram = "mmdoc";
      };
  in {
    packages = eachSystem (system: let
      pkgs = import nixpkgs {inherit system;};
    in {
      default = mkMmdoc pkgs;
      mmdoc = mkMmdoc pkgs;

      # A portable binary for Cloudflare Pages' x86_64 Linux build image.
      mmdoc-static = mkMmdoc pkgs.pkgsStatic;
    });
  };
}
