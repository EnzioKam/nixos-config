{
  imports = [
    ../programs/common
    ../programs/laptop
  ];

  home.sessionVariables = {
    WOBSOCK = "$XDG_RUNTIME_DIR/wob.sock";
    XDG_CURRENT_DESKTOP = "sway";
  };

  xdg.configFile."xfce4/helpers.rc".text = "TerminalEmulator=footclient";
}
