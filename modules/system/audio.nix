{ pkgs, ... }: {
  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
    alsa.support32Bit = true;
  };

  services.pulseaudio.enable = false;

  # ALC897 auto-mutes the rear Line Out whenever the front-panel HP jack senses
  # a plug. Disabling this lets pavucontrol's Port dropdown switch between the
  # front headphones and rear speakers manually, instead of the codec forcing it.
  systemd.services.alc897-disable-automute = {
    description = "Disable ALC897 auto-mute for independent HP/Line Out routing";
    wantedBy = [ "multi-user.target" ];
    after = [ "sound.target" ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      ExecStart = pkgs.writeShellScript "alc897-disable-automute" ''
        for id in /proc/asound/card*/id; do
          card=$(cat "$id")
          if ${pkgs.alsa-utils}/bin/amixer -c "$card" controls 2>/dev/null \
               | ${pkgs.gnugrep}/bin/grep -q "'Auto-Mute Mode'"; then
            ${pkgs.alsa-utils}/bin/amixer -c "$card" set 'Auto-Mute Mode' Disabled
            exit 0
          fi
        done
      '';
    };
  };
}
