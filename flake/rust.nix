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
        (rust-bin.stable.latest.default.override {
          extensions = [ "rust-src" ];
          targets = [ "wasm32-wasip1" "wasm32-wasip2" "wasm32-wasip3" ];
        })
      ];
    };
  };
}
