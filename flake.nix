{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-filter.url = "github:numtide/nix-filter";
    flake-parts.url = "github:hercules-ci/flake-parts";
    devshell.url = "github:numtide/devshell";
    tcc-overlay.url = "github:vesdev/tcc-overlay";
    tcc-overlay.inputs.nixpkgs.follows = "nixpkgs";
    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } (
      { withSystem, flake-parts-lib, ... }:
      let
        inherit (flake-parts-lib) importApply;
        flakeModules.default = importApply ./flake { inherit withSystem; };
      in
      {
        flake = {
          inherit flakeModules;
        };
        imports = [
          inputs.devshell.flakeModule
          flakeModules.default
        ];
        systems = [
          "x86_64-linux"
          "aarch64-linux"
        ];
      }
    );
}
