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
  };
}
