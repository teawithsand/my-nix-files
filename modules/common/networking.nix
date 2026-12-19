{ pkgs, lib, ... }:
{
  networking.nat = {
    enable = true;
    internalInterfaces = [ "ve-+" ];
  };

  environment.systemPackages = with pkgs; [
    networkmanager-openvpn
  ];

  # Grant wpa_supplicant access to certs, so wfi networks with these certs work fine.
  systemd.services.wpa_supplicant.serviceConfig = {
    ProtectHome = lib.mkForce "tmpfs";
    BindReadOnlyPaths = lib.mkAfter [ "-/home/jan/Documents/certs" ];
  };

  services.resolved.llmnr = "false";
  services.avahi.enable = false;
  services.resolved.settings.Resolve.MulticastDNS = false;

  networking.networkmanager = {
    enable = true;
    wifi.scanRandMacAddress = true;
    settings = {
      connection."wifi.mac-address-randomization" = "1";
      connection."ipv4.ignore-auto-dns" = true;
      connection."ipv6.ignore-auto-dns" = true;
      device."wifi.scan-rand-mac-address" = true;
    };
    plugins = with pkgs; [ networkmanager-openvpn ];
  };

  services.dbus.packages = with pkgs; [
    networkmanager-openvpn
  ];

  services.resolved = {
    enable = true;
    settings.Resolve = {
      DNSSEC = "true";
      Domains = [ "~." ];
      DNSOverTLS = "true";
      FallbackDNS = [
        "1.1.1.1#one.one.one.one"
        "1.0.0.1#one.one.one.one"
      ];
    };
  };

  networking.nameservers = [
    "1.1.1.1#one.one.one.one"
    "1.0.0.1#one.one.one.one"
  ];

  networking.nftables.enable = true;
  networking.firewall = {
    enable = true;
    allowPing = true;
    filterForward = true;

    extraForwardRules = ''
      # Docker bridge
      iifname "docker0" accept
      oifname "docker0" ct state established,related accept

      # nerdctl
      iifname "nerdctl0" accept
      oifname "nerdctl0" ct state established,related accept

      # Allow all bridge networks
      iifname "br-*" accept
      oifname "br-*" ct state established,related accept
    '';
    allowedTCPPorts = [
      4242
      4245
    ];
    allowedUDPPorts = [
      4242
      4245
    ];
  };
}
