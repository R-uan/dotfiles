{
  pkgs,
  ...
}: {
  imports = [
    ./programs/default.nix
    ./packages/default.nix
    ./theme
  ];

  home.username = "bunny";
  home.homeDirectory = "/home/bunny";

  home.sessionVariables = {
    EDITOR = "nvim";
  };

  # Per-file symlinks (recursive = true) so the theme module can add
  # generated files alongside the static ones without conflicting with a
  # whole-dir symlink.
  xdg.configFile = {
    nvim      = { source = ./config/nvim;      recursive = true; };
    hypr      = { source = ./config/hypr;      recursive = true; };
    btop      = { source = ./config/btop;      recursive = true; };
    yazi      = { source = ./config/yazi;      recursive = true; };
    quickshell = { source = ./config/quickshell; recursive = true; };
  };

  # Emoji table for the launcher's ":" mode (emoji, group, subgroup, name, keywords)
  xdg.dataFile."quickshell/emojis.txt".source = "${pkgs.rofi-emoji}/share/rofi-emoji/all_emojis.txt";

  # Don't change this unless you're rebuilding the system cleanly
  home.stateVersion = "25.05";
}
