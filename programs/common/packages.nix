{ pkgs, ... }:

{
  # Packages that should be installed to the user profile
  home.packages = with pkgs; [
    bashmount
    bc
    brave
    clang-tools
    fd
    gcc
    gdb
    glib
    gnumake
    jq
    julia-mono
    libreoffice
    nerd-fonts.dejavu-sans-mono
    nerd-fonts.fira-code
    nerd-fonts.jetbrains-mono
    neovim
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    noto-fonts-color-emoji
    pfetch-rs
    powertop
    python311
    ripgrep
    sysfsutils
    texliveFull
    unzip
    usbutils
    xdg-utils
    zip
  ];
}
