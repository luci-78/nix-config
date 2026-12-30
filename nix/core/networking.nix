{ hostVars, baseVars, ... }:

{
  networking = {
    networkmanager = {
      enable = true;
      wifi.backend = "iwd";
    };
    hostName = hostVars.hostname;
  };
  users.users.${baseVars.username}.extraGroups = [ "networkmanager" ];
}
