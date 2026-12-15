{pkgs, ...}: {
  programs.neovim = {
    enable = false;
    vimAlias = true;
    package = pkgs.neovim;
    withRuby = false;
    withPython3 = false;
  };
}
