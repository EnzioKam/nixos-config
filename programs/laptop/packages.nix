{ pkgs, ... }:

{
  home.packages = with pkgs; [
    blueman
    file-roller
    networkmanagerapplet
    pavucontrol
    polkit_gnome
    qpdfview
    remmina
    thunar
    thunar-archive-plugin
    thunar-volman
    xfce4-exo
  ];
}
