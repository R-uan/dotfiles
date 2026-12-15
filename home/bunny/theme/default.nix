{ pkgs, lib, ... }:
let
  palette = import ./palette.nix;
  d = palette.dark;
  l = palette.light;

  # Quickshell singleton generator — produces Theme.{dark,light}.qml
  mkQuickshellTheme = p: ''
    pragma Singleton
    import QtQuick

    QtObject {
      readonly property string colour0: "${p.c0}"
      readonly property string colour1: "${p.c1}"
      readonly property string colour2: "${p.c2}"
      readonly property string colour3: "${p.c3}"
      readonly property string colour4: "${p.c4}"
      readonly property string colour5: "${p.c5}"
      readonly property string colour6: "${p.c6}"
      readonly property string colour7: "${p.c7}"

      readonly property string success: "${p.success}"
      readonly property string warning: "${p.warning}"
      readonly property string error:   "${p.error}"
      readonly property string muted:   "${p.muted}"

      readonly property string primary0:      "${p.primary0}"
      readonly property string primary1:      "${p.primary1}"
      readonly property string primary2:      "${p.primary2}"
      readonly property string primary3:      "${p.primary3}"
      readonly property string primary0Hover: "${p.primary0Hover}"
      readonly property string primary2Hover: "${p.primary2Hover}"

      readonly property string background0: "${p.bg0}"
      readonly property string background1: "${p.bg1}"
      readonly property string background2: "${p.bg2}"
      readonly property string border:      "${p.border}"

      readonly property string foreground0: "${p.fg0}"
      readonly property string foreground1: "${p.fg1}"
    }
  '';

  btopTheme = with d; ''
    theme[main_bg]="${bg0}"
    theme[main_fg]="${c7}"
    theme[title]="${primary0}"
    theme[hi_fg]="${c5}"
    theme[selected_bg]="${bg2}"
    theme[selected_fg]="${c6}"
    theme[inactive_fg]="${muted}"
    theme[graph_text]="${c7}"
    theme[meter_bg]="${primary2}"
    theme[proc_misc]="${c5}"
    theme[cpu_box]="${primary0}"
    theme[mem_box]="${c5}"
    theme[net_box]="${c6}"
    theme[proc_box]="${muted}"
    theme[div_line]="${primary2}"
    theme[temp_start]="${primary0}"
    theme[temp_mid]="${muted}"
    theme[temp_end]="${c5}"
    theme[cpu_start]="${primary0}"
    theme[cpu_mid]="${c5}"
    theme[cpu_end]="${c6}"
    theme[free_start]="${primary0}"
    theme[free_mid]="${c5}"
    theme[free_end]="${c6}"
    theme[cached_start]="${muted}"
    theme[cached_mid]="${c5}"
    theme[cached_end]="${warning}"
    theme[available_start]="${c6}"
    theme[available_mid]="${c5}"
    theme[available_end]="${primary0}"
    theme[used_start]="${c2}"
    theme[used_mid]="${muted}"
    theme[used_end]="${c5}"
    theme[download_start]="${primary0}"
    theme[download_mid]="${c5}"
    theme[download_end]="${warning}"
    theme[upload_start]="${c6}"
    theme[upload_mid]="${c5}"
    theme[upload_end]="${primary0}"
    theme[process_start]="${primary0}"
    theme[process_mid]="${c5}"
    theme[process_end]="${warning}"
  '';

  rofiColors = with d; ''
    * {
        background0:     ${bg0};
        background1:     ${bg1};
        background2:     ${bg2};

        foreground0:     ${fg0};
        foreground1:     ${fg1};
        foreground-dim:  ${c5};

        primary:         ${primary0};
        primary-hover:   ${primary0Hover};
        muted:           ${muted};
        border-col:      ${border};

        success:         ${success};
        warning:         ${warning};
        error:           ${error};

        shade0:          ${c0};
        shade1:          ${c1};
        shade2:          ${c2};
        shade3:          ${c3};
        shade4:          ${c4};
        shade5:          ${c5};
        shade6:          ${c6};
        shade7:          ${c7};

        background0-alpha: ${bg0Alpha};
        background1-alpha: ${bg1Alpha};

        background:      @background0;
        selected:        @primary;
        selected-bg:     @background2;
        selected-border: @shade3;
    }
  '';

  yaziTheme = with d; ''
    [mgr]
    cwd              = { fg = "${c6}", italic = true }
    find_keyword     = { fg = "${fg1}", bold = true, underline = true }
    find_position    = { fg = "${c5}", italic = true }
    symlink_target   = { fg = "${primary0}", italic = true }
    marker_copied    = { fg = "${success}", bg = "${success}" }
    marker_cut       = { fg = "${fg1}", bg = "${fg1}" }
    marker_marked    = { fg = "${primary0}", bg = "${primary0}" }
    marker_selected  = { fg = "${c6}", bg = "${c6}" }
    count_copied     = { fg = "${bg0}", bg = "${success}" }
    count_cut        = { fg = "${bg0}", bg = "${fg1}" }
    count_selected   = { fg = "${bg0}", bg = "${c6}" }
    border_symbol    = "│"
    border_style     = { fg = "${c2}" }

    [indicator]
    parent  = { fg = "${c7}", bg = "${c1}" }
    current = { fg = "${fg1}", bg = "${c2}", bold = true }
    preview = { fg = "${c7}", bg = "${c1}" }

    [tabs]
    active   = { fg = "${bg0}", bg = "${primary0}", bold = true }
    inactive = { fg = "${c5}", bg = "${bg1}" }

    [mode]
    normal_main = { fg = "${bg0}", bg = "${primary0}", bold = true }
    normal_alt  = { fg = "${c6}", bg = "${c1}" }
    select_main = { fg = "${bg0}", bg = "${c6}", bold = true }
    select_alt  = { fg = "${c6}", bg = "${c1}" }
    unset_main  = { fg = "${bg0}", bg = "${c5}", bold = true }
    unset_alt   = { fg = "${c5}", bg = "${c1}" }

    [status]
    perm_type       = { fg = "${c6}" }
    perm_read       = { fg = "${success}" }
    perm_write      = { fg = "${c7}" }
    perm_exec       = { fg = "${fg1}" }
    perm_sep        = { fg = "${c3}" }
    progress_label  = { fg = "${fg1}", bold = true }
    progress_normal = { fg = "${primary0}", bg = "${c1}" }
    progress_error  = { fg = "${fg1}", bg = "${c3}" }

    [which]
    mask            = { bg = "${bg1}" }
    cand            = { fg = "${fg1}" }
    rest            = { fg = "${c3}" }
    desc            = { fg = "${c5}" }
    separator_style = { fg = "${c3}" }

    [confirm]
    border  = { fg = "${primary0}" }
    title   = { fg = "${fg1}" }
    btn_yes = { reversed = true }

    [spot]
    border = { fg = "${primary0}" }
    title  = { fg = "${fg1}" }

    [notify]
    title_info  = { fg = "${c6}" }
    title_warn  = { fg = "${c7}" }
    title_error = { fg = "${fg1}", bold = true }

    [pick]
    border = { fg = "${primary0}" }
    active = { fg = "${fg1}", bold = true }

    [input]
    border   = { fg = "${primary0}" }
    selected = { reversed = true }

    [cmp]
    border = { fg = "${primary0}" }
    active = { reversed = true }

    [tasks]
    border  = { fg = "${primary0}" }
    title   = { fg = "${fg1}" }
    hovered = { fg = "${fg1}", underline = true }
  '';

  makoConfig = with d; ''
    # mako notification daemon (1.11)
    # Generated from home/bunny/theme/default.nix — palette comes from palette.nix.
    # Apply changes without restarting: makoctl reload

    ### Global

    sort=-time
    layer=overlay
    anchor=top-right
    max-visible=5
    # quickshell's notification center reads `makoctl history -j`; the default of 5
    # made the panel forget almost everything.
    max-history=100
    # Stack repeats from the same app instead of flooding the corner.
    group-by=app-name,category

    # Tell quickshell straight away so its notification center can timestamp
    # the notification (mako's JSON has no time) and refresh without polling.
    on-notify=exec qs -p ~/.config/quickshell ipc call notifications arrived

    ### Layout

    font=Iosevka 12
    width=350
    height=110
    margin=5
    padding=7
    border-size=1
    border-radius=6
    icons=0
    # Only takes effect if icons=1.
    max-icon-size=64

    ### Colors

    background-color=${bg0}
    text-color=${c7}
    border-color=${primary0}
    # Default is blue; keep the "value" hint bar monochrome.
    progress-color=over ${c2}

    ### Behavior

    default-timeout=5000
    ignore-timeout=1
    on-button-left=invoke-default-action
    on-button-middle=dismiss-group
    on-button-right=dismiss

    ### Urgency

    [urgency=low]
    border-color=${muted}
    text-color=${success}
    default-timeout=3000

    [urgency=normal]
    border-color=${primary0}
    text-color=${c7}

    # NOTE: mako only knows low/normal/critical. The old [urgency=high] section
    # never matched, so critical alerts were silently expiring after 5s.
    [urgency=critical]
    background-color=${bg1}
    border-color=${c6}
    text-color=${fg1}
    border-size=2
    default-timeout=0

    ### Criteria

    # Pick an action with rofi when a notification offers more than the default one.
    [actionable]
    on-button-middle=exec makoctl menu -n "$id" -- rofi -dmenu -p "Action"

    # Placeholder shown once max-visible is exceeded.
    [hidden]
    format=<i>%h more notifications</i>
    border-color=${muted}
    text-color=${success}

    ### Modes — toggle with: makoctl mode -t do-not-disturb

    [mode=do-not-disturb]
    invisible=1

    # Critical alerts still get through while silenced.
    [mode=do-not-disturb urgency=critical]
    invisible=0
  '';

  # Neovim colorscheme — uses the palette block at the top, then does its own
  # highlight calls. We only regenerate the palette block; the hi() body
  # comes from the original file verbatim.
  nvimColorscheme = with d; ''
    -- forest_dark.nvim
    -- A monochromatic greyscale theme with transparent background.
    -- Palette generated from home/bunny/theme/palette.nix — do not edit by hand.

    local M = {}

    vim.g.colors_name = "forestdark"

    local palette = {
      colour0   = "${c0}",
      colour1   = "${c1}",
      colour2   = "${c2}",
      colour3   = "${c3}",
      colour4   = "${c4}",
      colour5   = "${c5}",
      colour6   = "${c6}",
      colour7   = "${c7}",

      success   = "${success}",
      warning   = "${warning}",
      error     = "${error}",
      muted     = "${muted}",

      primary0  = "${primary0}",
      primary1  = "${primary1}",
      primary2  = "${primary2}",
      primary3  = "${primary3}",
      primary0h = "${primary0Hover}",
      primary2h = "${primary2Hover}",

      bg0       = "NONE",
      bg1       = "${bg1}",
      bg2       = "${bg2}",
      border    = "${border}",

      fg0       = "${fg0}",
      fg1       = "${fg1}",

      none      = "NONE",
    }

  '' + builtins.readFile ./nvim-forestdark-body.lua;

  # Hypr globals regenerated so appearance pulls from palette.
  hyprGlobals = with d; ''
    local M      = {}
    -- Programs
    M.programs   = {
      terminal     = "kitty",
      fileManager  = "dolphin",
      appLauncher  = "rofi -show drun",
    }

    -- Appearance (generated from home/bunny/theme/palette.nix)
    M.appearance = {
      active_border    = "${lib.removePrefix "#" d.primary0}",
      inactive_border  = "${lib.removePrefix "#" d.border}",

      gap_in           = 2,
      gap_out          = 2,
      border_size      = 2,
      rounding         = 12,
    }

    return M;
  '';

in {
  # ─── Palette-generated config files ──────────────────────────────────────
  xdg.configFile = {
    "quickshell/config/Theme.dark.qml".text = mkQuickshellTheme d;
    "quickshell/config/Theme.light.qml".text = mkQuickshellTheme l;
    "btop/themes/bunny.theme".text = btopTheme;
    "rofi/themes/colors.rasi".text = rofiColors;
    "yazi/theme.toml".text = yaziTheme;
    "mako/config".text = makoConfig;
    "hypr/globals.lua".text = hyprGlobals;
    "nvim/colors/forestdark.lua".text = nvimColorscheme;
  };

  # ─── GTK (affects GTK3/GTK4 apps: Thunar, Nautilus, Zen, etc.) ───────────
  gtk = {
    enable = true;
    theme = {
      name = "adw-gtk3-dark";
      package = pkgs.adw-gtk3;
    };
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
    font = {
      name = "Iosevka";
      size = 11;
    };
    gtk3.extraConfig = { gtk-application-prefer-dark-theme = true; };
    gtk4.extraConfig = { gtk-application-prefer-dark-theme = true; };
  };

  # Keep GTK4 happy on Wayland
  dconf.settings."org/gnome/desktop/interface" = {
    color-scheme = "prefer-dark";
    gtk-theme = "adw-gtk3-dark";
    icon-theme = "Papirus-Dark";
    cursor-theme = "Bibata-Modern-Classic";
  };

  # ─── Qt (uses qt6ct + kvantum for a GTK-matching look) ───────────────────
  qt = {
    enable = true;
    platformTheme.name = "qtct";
    style = {
      name = "kvantum";
      package = pkgs.libsForQt5.qtstyleplugin-kvantum;
    };
  };

  # ─── Cursor (shared across GTK/Qt/X11/Wayland via home.pointerCursor) ────
  home.pointerCursor = {
    size = 24;
    gtk.enable = true;
    x11.enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Classic";
  };
}
