{ lib, ... }:
{
  imports =
    [
      ../modules/common
      
      ./machine.nix
      ./packages.nix
      ./hardware-configuration.nix
    ];

    networking.hostName = "xinos";
}
