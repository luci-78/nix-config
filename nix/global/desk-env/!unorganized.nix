{ inputs, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    swaybg
    hyprlauncher
    hyprlock
    hypridle
    inputs.hyprscreenshot.packages.x86_64-linux.default
    # brightness/media in binds.lua
    brightnessctl
    playerctl
  ];
}
