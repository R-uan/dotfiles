# modules/boot.nix
{ ... }: {
  boot = {
    loader = {
      efi = {
        canTouchEfiVariables = true;
      };

      systemd-boot = {
        enable = true;
        configurationLimit = 5;
      };
    };

    kernelModules = [
      "i2c-dev"
    ];

    kernelParams = [
      "quiet"
      "splash"
      "udev.log_level=3"
      "rd.udev.log_level=3"
      "rd.systemd.show_status=false"
      "amdgpu.ppfeaturemask=0xffffffff" # destrava edição de tensão/clock (CoreCtrl)
    ];

    kernel.sysctl = {
      "vm.swappiness" = 10;
      "vm.page-cluster" = 0;
    };

    consoleLogLevel = 0;
    plymouth.enable = true;
  };

  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 25;
    priority = 100;
  };
}