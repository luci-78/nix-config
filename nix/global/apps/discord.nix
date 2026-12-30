{ inputs, lib, pkgs, baseVars, ... }:

{
  hm = { config, ... }: {
    imports = [ inputs.nixcord.homeModules.nixcord ];

    # some weird media encoding bug with graphics acceleration on modern intel cpus
    home.packages = [(pkgs.symlinkJoin {
      name = "discord-phoenix-graphics-fix";
      paths = [ config.programs.nixcord.finalPackage.phoenix ];
      nativeBuildInputs = [ pkgs.makeWrapper ];
      postBuild = ''
        wrapProgram "$out/bin/discord-phoenix" \
          --set INTEL_DEBUG noccs
      '';
    })];

    programs.nixcord = {
      enable = true;
      user = baseVars.username;
      discord.phoenix = {
        enable = true;
        installPackage = false; # so I can wrap it first (see home.packages above)
        clientMod = "sunbird";
        sunbird.userPlugins = {
          quick-reply = pkgs.fetchurl {
            url = "https://github.com/verstummter/quick-reply/raw/f602fb3ef20a5c2a84b445604b1a2adf9d5f8370/quick-reply.wasm";
            hash = "sha256-bchv+41qNC9SC9HO9ObScyehpOi5kR0zwBdcL1xiThc=";
          };
        };
      };
      config.plugins.sunbird = {
        desktop-themes = {
          enable = true;
          theme = "Catppuccin Mocha";
        };
        text-replace = {
          enable = true;
          rules = ''
            /^x$/i=>:x:
            /^c$/i=>:yellow_square:
            /^v$/i=>:white_check_mark:
          '';
        };
      } // lib.genAttrs ([
        # keep-sorted start
        "clear-urls"
        "disable-call-idle"
        "fakenitro"
        "favorite-anything"
        "message-logger"
        "no-ads"
        "no-f1"
        "no-telemetry"
        "reverse-image-search"
        "spotify-tweaks"
        # keep-sorted end
      ]) (name: { enable = true; });
    };
  };
}
