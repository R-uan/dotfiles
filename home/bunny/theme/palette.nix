# Single source of truth for the monochrome greyscale theme.
# Every config file (quickshell, nvim, btop, rofi, yazi, mako, kitty,
# starship, zed, hypr) reads its colors from here.
#
# Naming:
#   c0..c7         base greyscale ramp, dark to light
#   bg0..bg2       window backgrounds, darkest to lightest
#   fg0, fg1       foregrounds
#   primary0..3    "accent" ramp used for active elements
#   primary0Hover, primary2Hover
#   border         subtle divider line
#   success, warning, error, muted  semantic
rec {
  dark = rec {
    c0 = "#1a1a1a";
    c1 = "#252525";
    c2 = "#303030";
    c3 = "#4a4a4a";
    c4 = "#6e6e6e";
    c5 = "#8a8a8a";
    c6 = "#a6a6a6";
    c7 = "#c4c4c4";

    bg0 = "#151515";
    bg1 = "#1c1c1c";
    bg2 = "#242424";

    fg0 = "#c8c8c8";
    fg1 = "#e0e0e0";

    primary0 = "#6e6e6e";
    primary1 = "#7e7e7e";
    primary2 = "#2a2a2a";
    primary3 = "#4a4a4a";
    primary0Hover = "#8a8a8a";
    primary2Hover = "#363636";

    border = "#2e2e2e";

    success = "#8e8e8e";
    warning = "#a4a4a4";
    error   = "#c4c4c4";
    muted   = "#505050";

    # Translucent variants (Hyprland blurs behind these)
    bg0Alpha = "#151515e6";
    bg1Alpha = "#1c1c1cbf";
  };

  light = rec {
    c0 = "#f2f2f2";
    c1 = "#e4e4e4";
    c2 = "#d0d0d0";
    c3 = "#b0b0b0";
    c4 = "#8a8a8a";
    c5 = "#727272";
    c6 = "#5a5a5a";
    c7 = "#424242";

    bg0 = "#e8e8e8";
    bg1 = "#dedede";
    bg2 = "#d4d4d4";

    fg0 = "#2a2a2a";
    fg1 = "#444444";

    primary0 = "#6a6a6a";
    primary1 = "#787878";
    primary2 = "#d4d4d4";
    primary3 = "#8e8e8e";
    primary0Hover = "#5a5a5a";
    primary2Hover = "#e4e4e4";

    border = "#c0c0c0";

    success = "#6e6e6e";
    warning = "#848484";
    error   = "#949494";
    muted   = "#9a9a9a";

    bg0Alpha = "#e8e8e8e6";
    bg1Alpha = "#dededebf";
  };
}
