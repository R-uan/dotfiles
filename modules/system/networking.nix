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

  # Cloudflare Warp (For FFXIV Better Routing)
  # Uses the upstream NixOS module so the daemon gets the capabilities,
  # state/runtime dirs and resolv.conf write access it needs; the bare
  # systemd.services.warp-svc setup we had before failed to bring up the
  # firewall on the new 2026.8 release.
  services.cloudflare-warp.enable = true;

  # warp-svc has `/usr/sbin/nft` hardcoded for its split-tunnel firewall
  # (not resolved via PATH), so bind-mount nftables' nft into that spot
  # inside the service's namespace. Without this, every `warp-cli connect`
  # fails with "Failed to start firewall: No such file or directory".
  systemd.services.cloudflare-warp.serviceConfig.BindReadOnlyPaths =
    [ "${pkgs.nftables}/bin/nft:/usr/sbin/nft" ];
}
