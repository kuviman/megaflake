localFlake:

{ inputs, ... }:

{
  perSystem = { system, ... }:
    {
      _module.args.pkgs = import inputs.nixpkgs {
        inherit system;
        overlays = [
          inputs.tcc-overlay.overlays.default
          inputs.rust-overlay.overlays.default
        ];
        config = { };
      };
      imports = [
        ./c.nix
        ./rust.nix
        ./odin.nix
        ./lean.nix
      ];
      mega = {
        c.enable = true;
        rust.enable = true;
        odin.enable = true;
        lean.enable = true;
      };
      devshells.default = { };
    };
}
