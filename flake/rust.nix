{ pkgs, lib, config, ... }:

{
  options.mega.rust = {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
    };
  };
  config = lib.mkIf config.mega.rust.enable {
    devshells.default = {
      packages = with pkgs; [
        cargo
      ];
    };
  };
}
