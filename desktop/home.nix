{
  imports = [
    ../programs/common
    ../programs/desktop
  ];

  home.sessionVariables.XDG_CURRENT_DESKTOP = "KDE";

  xdg.configFile."fontconfig/conf.d/10-hm-fonts.conf".force = true;
}
