{ pkgs, lib, config, ... }:

{
  options.mega.c = {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
    };
  };
  config = lib.mkIf config.mega.c.enable {
    devshells.default = {
      packages = with pkgs; [
        tinycc
        # gcc
        clang
        clang-tools
      ];
    };
  };
}
