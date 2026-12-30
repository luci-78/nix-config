{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # keep-sorted start
    (godsvg.override { enableWayland = true; })
    (nur.repos.Ev357.helium.override { enableWideVine = true; })
    obs-studio
    syncplay
    zed-editor
    # keep-sorted end
  ];
}
