# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{
  inputs,
  lib,
  pkgs,
  config,
  ...
}:
let
  activationScript = ''
    # will be rebuilt automatically
    rm -fv "''${XDG_CACHE_HOME:-$HOME/.cache}/ksycoca"*
  '';
in
{
  imports = [
    # Include the results of the hardware scan.
    /etc/nixos/hardware-import.nix

    # Packages
    ./pkgs

    # Nix LD options
    ./nix-ld.nix

    # Kernel configuration
    ./kernel

    # Stylix
    ./stylix
  ];

  # DONT Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = false;

  # gwub
  boot.loader = {

    grub = {
      enable = true;
      configurationLimit = 7;
      efiSupport = true;
      device = "nodev";
      useOSProber = false;
      extraEntries = ''
        menuentry "UEFI Firmware Settings" {
          fwsetup
        }
      '';

      minegrub-theme = {
        enable = true;
        splash = "100% Flakes!";
        background = "background_options/1.8  - [Classic Minecraft].png";
        boot-options-count = 7;
      };
    };

    efi.canTouchEfiVariables = true;

  };

  # Zswap
  boot.zswap = {
    enable = true;
    maxPoolPercent = 25;
    shrinkerEnabled = true;
    compressor = "zstd";
    acceptThresholdPercent = 90;
  };

  networking.hostName = "cratita"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Enable networking
  networking.networkmanager.enable = true;

  # No firewall,  i like it raw
  networking.firewall.enable = false;

  # Set your time zone.
  time.timeZone = "Europe/Bucharest";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "ro_RO.UTF-8";
    LC_IDENTIFICATION = "ro_RO.UTF-8";
    LC_MEASUREMENT = "ro_RO.UTF-8";
    LC_MONETARY = "ro_RO.UTF-8";
    LC_NAME = "ro_RO.UTF-8";
    LC_NUMERIC = "ro_RO.UTF-8";
    LC_PAPER = "ro_RO.UTF-8";
    LC_TELEPHONE = "ro_RO.UTF-8";
    LC_TIME = "ro_RO.UTF-8";
  };

  # Enable the X11 windowing system.
  # You can disable this if you're only using the Wayland session.
  services.xserver.enable = false;

  # Drivers
  services.xserver.videoDrivers = [ "amdgpu" ];

  # Enable flatpak + use nix-flatpak to declare what flatpaks to install
  # services.flatpak = {
  #   enable = true;
  #   packages = [ ];
  # };

  # Disable the KDE Plasma Desktop Environment. Allegedely
  services.desktopManager.plasma6.enable = false;
  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    plasma-browser-integration
    konsole
  ];
  services.displayManager = {
    autoLogin = {
      user = "dumi";
      enable = true;

    };
    defaultSession = "hyprland";
    ly = {
      enable = true;
    };
  };

  # Stuff now needed now that KDE is kill
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;
  # QT stuff for Hyprland
  # qt = {
  #   enable = true;
  #   platformTheme = "kde";
  #   style = "breeze";
  # };
  environment.etc."xdg/menus/applications.menu".source =
    "${pkgs.kdePackages.plasma-workspace}/etc/xdg/menus/plasma-applications.menu";

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Enable CUPS to print documents.
  services.printing.enable = false;

  # ClamAV freshclam
  services.clamav.updater.enable = true;

  # Hamachi
  # services.logmein-hamachi.enable = true;

  # LACT
  services.lact.enable = true;
  hardware.amdgpu.overdrive.enable = true;
  hardware.i2c = {
    enable = true;
    group = "i2c";
  };
  # QBitTorrent
  #services.qbittorrent = {
  #  enable = true;
  #  package = pkgs.qbittorrent-enhanced;
  #};

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # Use the WirePlumber session manager
    #wireplumber.enable = true;
  };

  # Dolphin mounting
  services.udisks2.enable = true;

  # Enable touchpad support (enabled default in most desktopManager).
  services.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."dumi" = {
    isNormalUser = true;
    description = "dumi";
    extraGroups = [
      "networkmanager"
      "wheel"
      "i2c"
    ];
  };

  # Install firefox.
  programs.firefox = {
    enable = true;
    preferencesStatus = "user";
  };

  # Install steam.
  programs.steam = {
    enable = true;
    extraCompatPackages = with pkgs; [
      proton-ge-bin
    ];
    extest.enable = true;
    extraPackages = [ pkgs.hidapi ];
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };
  # Gamemode
  programs.gamemode.enable = true;
  # Xwayland
  programs.xwayland.enable = true;

  # GPU Screen Recoder
  programs.gpu-screen-recorder.ui.enable = true;
  programs.gpu-screen-recorder.enable = true;

  systemd.services.gpu-screen-recorder.enable = false;
  systemd.user.services.gpu-screen-recorder.enable = false;

  # Appimages
  programs.appimage.binfmt = true;
  programs.appimage.enable = true;

  # Virt Manager
  programs.virt-manager.enable = true;
  # Enable Libvirtd
  virtualisation.libvirtd.enable = true;

  # LazyVim
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
  };

  # Hyprland
  programs.hyprland = {
    enable = true;
    package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
    portalPackage =
      inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
  };
  xdg.icons.fallbackCursorThemes = [ "Breeze_Light" ];

  # Droidcam
  programs.droidcam.enable = true;

  # OBS Studio
  programs.obs-studio = {
    enable = true;
    plugins = [ ];
    enableVirtualCamera = true;
  };

  # Font bullshit
  fonts = {
    packages = with pkgs; [
      nerd-fonts.jetbrains-mono
      noto-fonts-lgc-plus
    ];
    fontDir = {
      enable = true;
    };

  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  nix = {
    # Flakes
    settings.experimental-features = [
      "nix-command"
      "flakes"
    ];

    # Optimize store
    settings.auto-optimise-store = true;

    # Automatic Garbace Collection
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 30d";
    };

    # Max 2 jobs
    # settings.max-jobs = 2;

    # Nix LSP stuff
    nixPath = [ "nixpkgs=${inputs.nixpkgs}" ];
  };

  # nixpkgs.config = {
  #   problems.handlers = {
  #     "gtk+".broken = "warn"; # or "ignore"
  #   };
  # };

  # Nix Helper
  programs.nh = {
    flake = "/home/dumi/nixos-conf";
    enable = true;
  };

  nixpkgs.overlays = [
    (final: prev: {
      inherit (prev.lixPackageSets.lastest)
        nixpkgs-review
        nix-eval-jobs
        nix-fast-build
        colmena
        ;
    })
  ];

  nix.package = pkgs.lixPackageSets.latest.lix;

  # Enable nixos-enter
  system.tools.nixos-enter.enable = true;

  # Turn off firmware updates
  # services.fwupd.enable = false;

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  # A very dumb experiment
  # nix.settings.system-features = lib.mkForce [
  #   "gccarch-x86-64-v3"
  #   "gccarch-znver3"
  #   "benchmark"
  #   "big-parallel"
  #   "kvm"
  #   "nixos-test"
  # ];

  # nixpkgs.hostPlatform = {
  #   system = "x86_64-linux";
  #   gcc.arch = "znver3";
  #   gcc.tune = "znver3";
  # };

  # Jeg de script luat din nixpkgs/nixos/modules/services/desktop-managers/plasma6.nix
  # Nu pot sa iti garantez ce face
  # FIXME: ugly hack. See #292632 for details.
  system.userActivationScripts.rebuildSycoca = activationScript;
  systemd.user.services.nixos-rebuild-sycoca = {
    description = "Rebuild KDE system configuration cache";
    wantedBy = [ "graphical-session-pre.target" ];
    serviceConfig.Type = "oneshot";
    script = activationScript;
  };
  system.stateVersion = "26.05"; # Did you read the comment?
  # no i didn't i can't read sorry
}
