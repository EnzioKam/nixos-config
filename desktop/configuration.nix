{
  config,
  pkgs,
  lib,
  ...
}:

{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
    ../common/nixos.nix
  ];

  nix.settings = {
    nix-path = [
      "nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos"
      # "nixos-config=/etc/nixos/configuration.nix"
      "nixos-config=/home/enziokam/.config/home-manager/desktop/configuration.nix"
      "/nix/var/nix/profiles/per-user/root/channels"
    ];
    trusted-users = [ "enziokam" ];
    substituters = [
      "https://enziokam.cachix.org"
      "https://cache.lantian.pub/lantian"
    ];
    trusted-public-keys = [
      "enziokam.cachix.org-1:7i1bmD6zAFIVD2Gv4urHHk7JNB2CKFeGibUrA1pgiL4="
      "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
    ];
  };

  # Use the CachyOS kernel.
  # boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest;
  boot.extraModulePackages = with config.boot.kernelPackages; [
    nct6687d
    zenergy
  ];
  boot.blacklistedKernelModules = [ "nct6683" ];
  boot.kernelModules = [
    "nct6687"
    "zenergy"
  ];
  boot.extraModprobeConfig = "options nct6687 fanconfig=msi_alt1 msi_fan_brute_force=1";

  fileSystems."/home/enziokam/samsung860" = {
    options = [
      "nofail" # Prevents boot failure if the drive is disconnected
      "defaults"
    ];
  };

  networking.hostName = "nixos-desktop"; # Define your hostname.
  networking.wireless.enable = true; # Enables wireless support via wpa_supplicant.

  hardware.bluetooth.powerOnBoot = false;

  i18n = {
    inputMethod = {
      enable = true;
      type = "fcitx5";
      fcitx5 = {
        addons = with pkgs; [
          kdePackages.fcitx5-qt
          kdePackages.fcitx5-chinese-addons
        ];
      };
    };
  };

  # Enable the KDE Plasma Desktop Environment.
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;
  programs.kde-pim.enable = false;

  services.syncthing = {
    enable = true;
    openDefaultPorts = true;
    user = "enziokam";
    group = "users";
    extraFlags = [ "--no-default-folder" ];
    guiAddress = "0.0.0.0:8384";
  };
  networking.firewall.allowedTCPPorts = [ 8384 ];
  systemd.services.syncthing.wantedBy = lib.mkForce [ ];

  # Define a user account.
  users.users."enziokam" = {
    description = "Enzio Kam";
    extraGroups = [
      "gamemode"
      "kvm"
      "networkmanager"
      "wheel"
    ];
    packages = with pkgs; [
      kdePackages.kate
    ];
  };

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
    (catppuccin-kde.override {
      flavour = [ "mocha" ];
      accents = [ "mauve" ];
    })
    amdgpu_top
    freerdp
    kdePackages.fcitx5-configtool
    kdePackages.partitionmanager
    lact
    mangohud
    mangojuice
    podman-compose
    protonplus
  ];

  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    elisa
  ];

  environment.shellAliases = {
    rdpwin = "xfreerdp /v:127.0.0.1:3389 /scale:180 +dynamic-resolution";
  };

  programs.steam = {
    enable = true;
    extest.enable = true;
  };
  programs.gamemode = {
    enable = true;
    enableRenice = true;
    settings = {
      general.renice = 10;
    };
  };
  systemd.packages = with pkgs; [ lact ];
  systemd.services.lactd = {
    path = [ "/run/wrappers" ];
    wantedBy = [ "multi-user.target" ];
  };
  hardware.amdgpu.overdrive.enable = true;
  hardware.steam-hardware.enable = true;
  services.udev.extraRules = ''
    KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3434", ATTRS{idProduct}=="0110", MODE="0660", GROUP="users", TAG+="uaccess", TAG+="udev-acl"
    KERNEL=="hidraw*", ATTRS{idVendor}=="373b", ATTRS{idProduct}=="11d9|120a", MODE="0660", GROUP="users", TAG+="uaccess", TAG+="udev-acl"
  '';
  programs.coolercontrol.enable = true;

  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
    defaultNetwork.settings.dns_enabled = true;
  };

  programs.nix-ld.enable = true;

  system.stateVersion = "26.05"; # Did you read the comment?

}
