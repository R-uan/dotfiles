{ ... }: let
  p = (import ../theme/palette.nix).dark;
in {
  programs.kitty = {
    enable = true;

    font = {
      name = "Iosevka";
      size = 12;
    };

    settings = {
      enable_audio_bell = "no";
      window_padding_width = 14;
      remember_window_size = "yes";
      initial_window_width = 740;
      initial_window_height = 600;
      background_opacity = "0.91";
      dynamic_background_opacity = "yes";
      confirm_os_window_close = 0;
      update_check_interval = 0; # nix updates it

      # Cursor: a short trail when it jumps (nvim, tmux-like hops)
      cursor_shape = "beam";
      cursor_trail = 3;
      cursor_trail_decay = "0.1 0.3";

      # Scrollback and copying
      scrollback_lines = 10000;
      strip_trailing_spaces = "smart";
      url_style = "curly";

      # Desktop notification (mako) when a command over 15s finishes
      # while the window isn't focused. Needs shell integration (on by default).
      notify_on_cmd_finish = "unfocused 15";

      # Splits instead of the default tiling layouts
      enabled_layouts = "splits,stack";

      tab_title_template = "{index}: {title.split('/')[-1]}";
      tab_bar_style = "powerline";
      tab_powerline_style = "slanted";

      foreground = p.c7;
      background = p.bg0;
      selection_foreground = p.bg0;
      selection_background = p.primary0;
      cursor = p.c7;
      cursor_text_color = p.bg0;
      url_color = p.c5;

      active_border_color = p.primary0;
      inactive_border_color = p.c2;
      bell_border_color = p.warning;
      wayland_titlebar_color = p.bg0;
      macos_titlebar_color = p.bg1;

      active_tab_foreground = p.bg0;
      active_tab_background = p.primary0;
      inactive_tab_foreground = p.c7;
      inactive_tab_background = p.bg1;
      tab_bar_background = p.bg0;

      mark1_foreground = p.bg0;
      mark1_background = p.primary0;
      mark2_foreground = p.bg0;
      mark2_background = p.primary1;
      mark3_foreground = p.bg0;
      mark3_background = p.c6;

      color0 = p.c0;
      color1 = p.c7;
      color2 = p.success;
      color3 = p.warning;
      color4 = p.c3;
      color5 = p.c5;
      color6 = p.c6;
      color7 = p.c7;

      color8 = p.c1;
      color9 = p.c7;
      color10 = p.primary0;
      color11 = p.c7;
      color12 = p.primary0;
      color13 = p.c6;
      color14 = p.c7;
      color15 = p.fg1;
    };

    keybindings = {
      # New windows/tabs open in the current directory
      "ctrl+shift+enter" = "launch --cwd=current --location=vsplit";
      "ctrl+shift+minus" = "launch --cwd=current --location=hsplit";
      "ctrl+shift+t" = "new_tab_with_cwd";
      # Zoom the current split
      "ctrl+shift+z" = "toggle_layout stack";
      # Move between splits
      "ctrl+alt+h" = "neighboring_window left";
      "ctrl+alt+j" = "neighboring_window down";
      "ctrl+alt+k" = "neighboring_window up";
      "ctrl+alt+l" = "neighboring_window right";
    };
  };
}
