{ pkgs, ... }:

{
  home.packages = with pkgs; [
    antigravity-acp
    antimicrox
    calibre
    haruna
    zed-editor
  ];
}
