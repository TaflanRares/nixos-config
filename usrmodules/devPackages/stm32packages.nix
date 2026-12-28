{ config, lib, pkgs, ... }:

{
  options.custom.stm32.enable = lib.mkEnableOption "STM32 and CAN development tooling" // {
    default = true;
  };

  config = lib.mkIf (config.custom.stm32.enable && !config.custom.minimalBuild.enable) {
    home.packages = [
      (pkgs.callPackage ./stm32cubeprog.nix {})
      (pkgs.callPackage ./stm32cubemx.nix {})
      (pkgs.callPackage ./stm32cubemx2.nix {})
      (pkgs.callPackage ./vectorcandb.nix {})
    ];
  };
}
