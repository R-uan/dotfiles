{ ... }: let
  p = (import ../theme/palette.nix).dark;
in {
  programs.starship = {
    enable = true;
    enableZshIntegration = true;
    settings = {
      palette = "Bunny";
      format = ''$directory $character'';
      right_format = ''$git_branch'';
      add_newline = false;

      c.disabled = true;
      cmake.disabled = true;
      haskell.disabled = true;
      python.disabled = true;
      ruby.disabled = true;
      rust.disabled = true;
      perl.disabled = true;
      package.disabled = true;
      lua.disabled = true;
      nodejs.disabled = true;
      java.disabled = true;
      golang.disabled = true;

      username = {
        show_always = true;
        disabled = false;
      };

      conda = {
        style_user = "fg:${p.c6} bold";
        format = " [$symbol$environment](dimmed ${p.primary0}) ";
      };

      character = {
        success_symbol = "[🐇](${p.success} bold)";
        error_symbol = "[🐇](${p.error})";
        vicmd_symbol = "[🐇](${p.c6})";
      };

      directory = {
        format = "[  ](fg:${p.primary0})[$path](fg:${p.primary0} bold)";
        style = "fg:${p.c7}";
        truncation_length = 3;
        truncate_to_repo = false;
      };

      git_branch = {
        format = "[[  ](fg:${p.primary0} bold)$branch](fg:${p.primary0} bold)";
        style = "fg:${p.c2}";
      };

      git_status = {
        format = "[$all_status$ahead_behind](fg:${p.c2}) ";
        style = "fg:${p.primary1}";
        conflicted = "=";
        ahead = "⇡\${count}";
        behind = "⇣\${count}";
        diverged = "⇕⇡\${ahead_count}⇣\${behind_count}";
        up_to_date = "";
        untracked = "?\${count}";
        stashed = "";
        modified = "!\${count}";
        staged = "+\${count}";
        renamed = "»\${count}";
        deleted = "\${count}";
      };

      palettes = {
        Bunny = {
          background    = p.bg0;
          primary       = p.primary0;
          dprimary      = p.c2;
          lprimary      = p.c7;
          green         = p.success;
          complementary = p.primary1;
          accent        = p.c6;
          rose          = p.c7;
          pink          = p.warning;
        };
      };
    };
  };
}
