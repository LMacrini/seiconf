{ lib, ... }:
{
  flake.aspects.swaybg.deps = [
    "hjem"
    "wallpaper"
  ];

  flake.aspects.swaybg.module =
    { pkgs, ... }:
    let
      mod =
        { config, ... }:
        {
          systemd.services.swaybg = {
            enable = true;

            description = "swaybg wallpaper daemon";
            documentation = [ "https://github.com/swaywm/swaybg" ];
            partOf = [ config.wayland.systemd.target ];
            after = [ config.wayland.systemd.target ];
            wantedBy = [ config.wayland.systemd.target ];

            restartTriggers = [ config.wallpaper.image ];

            environment.RUST_BACKTRACE = "full";

            serviceConfig = {
              Type = "simple";
              Restart = "on-failure";
              RestartSec = 2;
              ExecStart = "${lib.getExe pkgs.swaybg} --image ${config.wallpaper.image}";
            };
          };
        };
    in
    {
      hjem.extraModules = [ mod ];
    };
}
