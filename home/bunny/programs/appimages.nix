{
  pkgs,
  ...
}: let
  apps = "/home/bunny/apps";
  run = "${pkgs.appimage-run}/bin/appimage-run";
in {
  xdg.desktopEntries = {
    archon = {
      name = "Archon";
      exec = "${run} ${apps}/archon-v9.6.94.AppImage";
      terminal = false;
      categories = ["Utility"];
    };

    epic-games-launcher = {
      name = "Epic Games Launcher";
      exec = "${run} ${apps}/EpicGamesLauncher-x86_64-6933dd34dd0b42ef911eb4836295591f.AppImage";
      terminal = false;
      categories = ["Game"];
    };
  };
}
