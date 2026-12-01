{ pkgs, lib, config, ... }:

{
  options.mega.lean = {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
    };
  };
  config = lib.mkIf config.mega.lean.enable {
    devshells.default = {
      packages = with pkgs; [
        lean
      ];
    };
  };
}
