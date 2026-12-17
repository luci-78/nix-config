{ pkgs, config, baseVars, ... }:

{
  services.gnome.gnome-keyring.enable = true;
  systemd.user.services.gnome-keyring = {
    wantedBy = [ "default.target" ];
    unitConfig.ConditionUser = baseVars.username;
    serviceConfig = {
      Type = "simple";
      ExecStart = pkgs.writeShellScript "gnome-keyring-unlock" ''
        echo ":3" | exec /run/wrappers/bin/gnome-keyring-daemon --unlock --replace --foreground --components=pkcs11,secrets
      '';
      Restart = "on-failure";
    };
  };
}
