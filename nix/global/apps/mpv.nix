{ pkgs, ... }:

{
  hm.programs.mpv = {
    enable = true;

    config = {
      input-default-bindings = false;
      input-builtin-bindings = false;
      sub-auto = "all";
      slang = "en";
      hwdec = "auto";
    };
    bindings = {
      "]" = "add speed 0.25";
      "[" = "add speed -0.25";
      SPACE = "cycle pause";
      RIGHT = "seek 5 exact";
      LEFT = "seek -5 exact";
      f = "cycle fullscreen";
      WHEEL_UP = "add volume 2";
      WHEEL_DOWN = "add volume -2";
      j = "add chapter -1";
      l = "add chapter 1";
      "`" = "script-binding console/enable";
    };
    scripts = with pkgs.mpvScripts; [
      mpv-osc-tethys
      thumbfast
    ];
  };
}
