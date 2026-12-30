{ inputs, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # keep-sorted start
    hypridle
    hyprlauncher
    hyprlock
    inputs.hyprscreenshot.packages.x86_64-linux.default
    swaybg
    # keep-sorted end

    # brightness/media in binds.lua
    brightnessctl
    playerctl
    # clipboard manager (frontend in quickshell)
    cliphist
    wl-clipboard
  ];
}
