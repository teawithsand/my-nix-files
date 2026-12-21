{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    yubikey-manager
    pcsc-tools # opcjonalnie: pcsc_scan do diagnostyki
  ];

  hardware.gpgSmartcards.enable = true;
  services.udev.packages = [ pkgs.yubikey-personalization ];
  services.pcscd.enable = true;

  # scdaemon ma korzystać z pcscd, a nie własnego CCID
  environment.etc."gnupg/scdaemon.conf".text = ''
    disable-ccid
  '';
}