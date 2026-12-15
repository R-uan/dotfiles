{ pkgs, inputs, ... }: {
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    # GE-Proton do unstable p/ games com ACE kernel-mode (Arknights Endfield).
    # O proton-ge-bin estável ainda tá em 10-34; o fix do DriverEntry veio no 11-10.
    extraCompatPackages = [
      inputs.nixpkgs-unstable.legacyPackages.${pkgs.stdenv.hostPlatform.system}.proton-ge-bin
    ];
  };

  # Gamescope: compositor isolado p/ Wayland/HDR e menos bugs de janela em jogos
  # (uso: `gamescope -W 2560 -H 1440 -r 144 -f -- %command%` nas opções do Steam)
  programs.gamescope = {
    enable = true;
    capSysNice = true; # permite subir prioridade sem ser root
  };

  # CoreCtrl: GUI p/ curvas de fan e undervolt na RX 7600.
  # Precisa do ppfeaturemask em kernelParams p/ destravar edição de tensão/clock.
  programs.corectrl.enable = true;

  # A policy do GameMode veio com allow_active=no, então o pkexec recusa os
  # helpers (governor, procsys, cpucorectl, gpuclockctl). Libera p/ sessão local
  # ativa — é desktop single-user.
  security.polkit.extraConfig = ''
    polkit.addRule(function(action, subject) {
      if ((action.id == "com.feralinteractive.GameMode.governor-helper" ||
           action.id == "com.feralinteractive.GameMode.cpu-helper" ||
           action.id == "com.feralinteractive.GameMode.gpu-helper" ||
           action.id == "com.feralinteractive.GameMode.procsys-helper") &&
          subject.local && subject.active) {
        return polkit.Result.YES;
      }
    });
  '';

  programs.gamemode = {
    enable = true;
    enableRenice = true;
    settings = {
      general = {
        renice = 10; # how aggressively it boosts process priority
        desiredgov = "performance"; # troca o governor durante o jogo e volta depois
      };
      cpu = {
        park_cores = "no";
        pin_cores = "no";
      };
    };
  };
}
