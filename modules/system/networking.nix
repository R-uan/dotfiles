{pkgs, ...}: {
  services.resolved.enable = true;

  networking = {
    hostName = "ruan-nixos";
    networkmanager = {
      enable = true;
    };
    resolvconf.useLocalResolver = false;

    nameservers = [
      "1.1.1.1"
      "8.8.8.8"
    ];

    hosts = {
      "127.0.0.1" = [
        "finance.local"
        "www.mostruario.sitemidas"
        "mostruario.sitemidas"
        "painelteste.sitemidas"
        "www.site2504.sitemidas"
        "site2504.sitemidas"
        "site26-teste.sitemidas"
        "www.site26-teste.sitemidas"
        "www.novo2504.sitemidas"
        "site01.sitemidas"
        "www.site01.sitemidas"
        "site02.sitemidas"
        "www.site02.sitemidas"
        "site03.sitemidas"
        "www.site03.sitemidas"
        "site04.sitemidas"
        "www.site04.sitemidas"
        "site05.sitemidas"
        "www.site05.sitemidas"
        "site06.sitemidas"
        "www.site06.sitemidas"
        "site07.sitemidas"
        "www.site07.sitemidas"
        "site08.sitemidas"
        "www.site08.sitemidas"
        "site09.sitemidas"
        "www.site09.sitemidas"
        "site10.sitemidas"
        "www.site10.sitemidas"
        "site11.sitemidas"
        "www.site11.sitemidas"
        "site12.sitemidas"
        "www.site12.sitemidas"
        "site13.sitemidas"
        "www.site13.sitemidas"
        "site14.sitemidas"
        "www.site14.sitemidas"
        "site15.sitemidas"
        "www.site15.sitemidas"
        "site16.sitemidas"
        "www.site16.sitemidas"
        "site17.sitemidas"
        "www.site17.sitemidas"
        "site18.sitemidas"
        "www.site18.sitemidas"
        "site19.sitemidas"
        "www.site19.sitemidas"
        "site20.sitemidas"
        "www.site20.sitemidas"
        "site21.sitemidas"
        "www.site21.sitemidas"
        "site22.sitemidas"
        "www.site22.sitemidas"
        "site23.sitemidas"
        "www.site23.sitemidas"
        "site24.sitemidas"
        "www.site24.sitemidas"
        "site25.sitemidas"
        "www.site25.sitemidas"
        "site26.sitemidas"
        "www.site26.sitemidas"
        "site27.sitemidas"
        "www.site27.sitemidas"
        "site28.sitemidas"
        "www.site28.sitemidas"
        "site29.sitemidas"
        "www.site29.sitemidas"
        "site30.sitemidas"
        "www.site30.sitemidas"
        "site31.sitemidas"
        "www.site31.sitemidas"
        "site32.sitemidas"
        "www.site32.sitemidas"
        "site33.sitemidas"
        "www.site33.sitemidas"
        "site34.sitemidas"
        "www.site34.sitemidas"
      ];
    };
  };

  # Cloudflare WARP via WireGuard (for FFXIV better routing).
  # We use wgcf-generated credentials with native wg-quick instead of the
  # cloudflare-warp daemon: no FHS assumptions, no DNS proxy clashing with
  # systemd-resolved, no hardcoded /usr/sbin/nft, and tight split-tunnel
  # scoping so only FFXIV-bound traffic takes the detour.
  #
  # Setup (one-time): `nix-shell -p wgcf` then
  #   wgcf register --accept-tos && wgcf generate
  # edit AllowedIPs to 204.2.29.0/24, drop the DNS= line, then
  #   sudo install -Dm600 wgcf-profile.conf /etc/wireguard/warp.conf
  networking.wg-quick.interfaces.warp = {
    configFile = "/etc/wireguard/warp.conf";
    autostart = true;
  };

  # Let bunny toggle wg-quick-warp.service without sudo so the Quickshell
  # widget can start/stop it through D-Bus like it did with warp-cli.
  security.polkit.extraConfig = ''
    polkit.addRule(function(action, subject) {
      if (action.id == "org.freedesktop.systemd1.manage-units" &&
          action.lookup("unit") == "wg-quick-warp.service" &&
          subject.user == "bunny") {
        return polkit.Result.YES;
      }
    });
  '';
}
