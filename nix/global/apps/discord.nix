{ inputs, baseVars, ... }:

{
  imports = [ inputs.nixcord.nixosModules.nixcord ];

  programs.nixcord = {
    enable = true;
    user = baseVars.username;
    discord.enable = false;
    discord.phoenix = {
      enable = true;
      sunbird.enable = true;
    };
  };
}
