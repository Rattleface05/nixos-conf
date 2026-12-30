{ inputs, pkgs, ... }:
{
  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
    vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    wget
    neovim
    signal-desktop
    croc
    discord
    openssh
    alacritty
    ghostty
    git
    github-cli
    lazygit
    codeblocksFull
    rustc
    cargo
    vscode

    # KDE stuff
    kdePackages.kate
    kdePackages.sddm-kcm
    kdePackages.filelight
    kdePackages.dolphin
    kdePackages.dolphin-plugins
    kdePackages.kio
    kdePackages.kio-extras
    kdePackages.kio-admin
    udisks
    kdePackages.solid
    kdePackages.okular
    kdePackages.kalk
    kdePackages.kcalc
    kdePackages.ark
    kdePackages.elisa
    kdePackages.drkonqi
    kdePackages.gwenview
    kdePackages.kdenlive
    kdePackages.spectacle
    kdePackages.kolourpaint
    # It's broken in hyprland for some reason??????
    # kdePackages.plasma-systemmonitor
    kdePackages.breeze-icons
    kdePackages.xdg-desktop-portal-kde
    kdePackages.kservice.out
    glib.bin
    noto-fonts
    #plasma-panel-colorizer

    # File preview packages
    kdePackages.ffmpegthumbs
    icoutils
    kdePackages.kdegraphics-thumbnailers
    kdePackages.kimageformats
    libappimage
    kdePackages.qtimageformats
    taglib

    gcc
    ventoy-full-qt
    valgrind
    fastfetch
    cowsay
    fortune
    # inputs.kwin-effects-better-blur-dx.packages.${pkgs.stdenv.hostPlatform.system}.default
    ripgrep
    lua-language-server
    nodejs
    jq
    tree
    fzf
    bash-completion
    nix-bash-completions
    nixd
    python3
    bat
    zip
    unzip
    haskell-language-server
    ghc
    statix
    wl-clipboard
    fd
    imagemagick
    (pkgs.writeShellApplication {
      name = "ns";
      runtimeInputs = with pkgs; [
        fzf
        nix-search-tv
      ];
      text = builtins.readFile "${pkgs.nix-search-tv.src}/nixpkgs.sh";
    })
    imgbrd-grabber
    inputs.twintail.packages.${pkgs.stdenv.hostPlatform.system}.default
    audacity
    microcode-amd
    (pkgs.bottles.override { removeWarningPopup = true; })
    epic-games-launcher
    qbittorrent-enhanced
    haguichi
    logmein-hamachi
    losslesscut

    # Fuck this shit
    # gpu-screen-recorder-ui
    # gpu-screen-recorder

    btop
    htop
    btrfs-progs
    btrfs-assistant
    clamav
    cmatrix
    gdu
    gimp
    krita
    godot
    localsend
    tor-browser
    vesktop
    mpv
    vlc
    obsidian
    kid3
    protonplus
    shadps4-qtlauncher
    r2modman
    prismlauncher
    vintagestory
    pipx
    ani-cli
    yt-dlp
    deadlock-mod-manager
    mangohud
    lutris
    pipes-rs
    rar
    obsidian
    stremio-linux-shell
    speedtest-rs
    wtf
    wtfis
    bc
    ffmpeg
    onlyoffice-desktopeditors
    gpu-screen-recorder-ui
    lact
    playerctl
    zellij
    tmux
    wine

    # Hypr
    hyprlauncher
    ddcutil

    # Nix User Repository pkgs
    # nur.repos.lonerOrz.fluxer

    # YAMIS
    (pkgs.callPackage ./yamis.nix { })
    #AppImage bullshit
    (pkgs.callPackage ./antra.nix { })

    # Source2Viewer
    (pkgs.callPackage ./source2viewer.nix { })
    # VPKMerge
    (pkgs.callPackage ./vpkmerge-gui.nix { })
  ];

  nixpkgs.config.permittedInsecurePackages = [
    "ventoy-qt5-1.1.18"
    "pnpm-11.27.0"
  ];

}
