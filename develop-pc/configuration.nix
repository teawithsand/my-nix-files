{ pkgs, lib, ... }:
{
  imports =
    [
      ../modules/common
      ../modules/hardware/asus.nix
      ../modules/hardware/displaylink.nix
      ../modules/hardware/nvidia-prime.nix
      ./packages.nix
      ./hardware-configuration.nix
    ];

  # Compress for btrfs
  fileSystems = {
    "/".options = [ "compress=zstd" ];
    "/home".options = [ "compress=zstd" ];
    "/nix".options = [ "compress=zstd" "noatime" ];
  };
  
  networking.hostName = "nixos";

  boot.initrd.luks.devices."luks-de544881-2897-42b9-a196-82c0deede50a" = {
    allowDiscards = true;
    bypassWorkqueues = true;
  };

  services.udisks2.settings."udisks2.conf" = {
    Encryption = {
      Options = "allow-discards";
    };
  };
}
