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

  # Compress for btrfs
  fileSystems = {
    "/".options = [ "compress=zstd" ];
    "/home".options = [ "compress=zstd" ];
    "/nix".options = [ "compress=zstd" "noatime" ];
  };
}
