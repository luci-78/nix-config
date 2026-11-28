{ pkgs, baseVars, ... }:

{
  environment.systemPackages = with pkgs; [
    quickshell

    qt6.qtbase
    qt6.qtdeclarative
    qt6.qtwayland
    qt6.qtsvg
  ];

  hm = { config, ... }: {
    xdg.configFile.quickshell.source = config.lib.file.mkOutOfStoreSymlink (baseVars.flakeDir + "/quickshell");
  };
}
