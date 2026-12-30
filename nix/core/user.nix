{ baseVars, ... }:

{
  users.users.${baseVars.username} = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
  };
  nix.settings.trusted-users = [ "root" baseVars.username ];
}
