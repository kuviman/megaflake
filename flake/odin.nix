{ pkgs, lib, config, ... }:

{
  options.mega.odin = {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
    };
  };
  config = lib.mkIf config.mega.odin.enable {
    devshells.default = {
      packages = with pkgs; [
        odin
      ];
    };
  };
}
