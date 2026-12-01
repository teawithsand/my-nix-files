{ pkgs, ... }:
{
  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
  };

  environment.systemPackages = with pkgs; [
    wl-clipboard
    mako
  ];

  services.displayManager.sessionPackages = [ pkgs.sway ];
}