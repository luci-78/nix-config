{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # keep-sorted start
    deno
    keep-sorted
    lazygit
    nodejs
    pnpm
    # keep-sorted end
  ];
}
