{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # keep-sorted start
    croc
    fd
    ffmpeg
    fzf
    jq
    micro
    ripgrep
    tree
    wget
    wl-clipboard
    zoxide
    # keep-sorted end
  ];

  environment.sessionVariables.EDITOR = "micro";
}
