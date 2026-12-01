{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../common/nixos.nix
  ];

  nix.settings = {
    nix-path = [
      "nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos"
      # "nixos-config=/etc/nixos/configuration.nix"
      "nixos-config=/home/enziokam/.config/home-manager/laptop/configuration.nix"
      "/nix/var/nix/profiles/per-user/root/channels"
    ];
    trusted-users = [ "enziokam" ];
  };

  boot.loader.efi.efiSysMountPoint = "/boot/efi";

  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.kernelParams = [ "amd_pstate=active" ];

  networking.hostName = "nixos"; # Define your hostname.

  # Enable Tailscale
  services.tailscale.enable = true;
  services.tailscale.useRoutingFeatures = "client";

  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  # Enable GVFs virtual filesystem support
  services.gvfs.enable = true;

  programs.auto-cpufreq = {
    enable = true;
    settings = {
      charger = {
        governor = "performance";
        turbo = "auto";
      };
      battery = {
        governor = "powersave";
        turbo = "auto";
      };
    };
  };

  programs.dconf.enable = true;

  # Define a user account.
  users.users.enziokam = {
    description = "Enzio Kam Hai Hong";
    extraGroups = [
      "networkmanager"
      "wheel"
      "video"
    ];
  };

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    at-spi2-atk
    dmidecode
    mesa-demos
    nvtopPackages.amd
    openconnect
  ];

  programs.wshowkeys.enable = true;

  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  system.stateVersion = "22.05"; # Did you read the comment?

  security.polkit.enable = true;

  security.pam.services.swaylock.text = ''
    # Account management
    account required pam_unix.so
    # Authentication management
    auth sufficient pam_unix.so   likeauth try_first_pass
    auth required pam_deny.so
    # Password management
    password sufficient pam_unix.so nullok sha512
    # Session management
    session required pam_env.so conffile=/etc/pam/environment readenv=0
    session required pam_unix.so
  '';

  services.xserver.videoDrivers = [ "modesetting" ];

  hardware = {
    graphics = {
      enable = true;
      enable32Bit = true;
    };
    amdgpu = {
      initrd.enable = true;
    };
  };

  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-wlr
      xdg-desktop-portal-gtk
    ];
    config.common.default = "*";
  };
}
