{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    wl-clipboard
    fd
    tree
    jq
    ffmpeg
    zoxide
    fzf
    croc
    micro
  ];

  environment.sessionVariables.EDITOR = "micro";
}
