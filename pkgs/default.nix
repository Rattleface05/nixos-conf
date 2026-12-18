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
    rustc
    cargo
    vscode

    # KDE stuff
    kdePackages.kate
    kdePackages.sddm-kcm
    kdePackages.filelight
    kdePackages.dolphin
    kdePackages.okular
    kdePackages.kalk
    kdePackages.kcalc
    kdePackages.ark
    kdePackages.elisa
    kdePackages.drkonqi
    kdePackages.gwenview
    kdePackages.spectacle
    kdePackages.kolourpaint
    kdePackages.plasma-systemmonitor
    kdePackages.plasma-integration
    kdePackages.kde-gtk-config
    kdePackages.kded
    kdePackages.breeze
    kdePackages.breeze-gtk
    kdePackages.breeze-icons
    glib.bin
    noto-fonts
    #plasma-panel-colorizer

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
    qbittorrent-enhanced
    haguichi
    logmein-hamachi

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
  # List of packages that don't fix the fucking GTK Apps-No Breeze Buttons-Problem
  # ++ [
  #   kdePackages.accounts-qt
  #   kdePackages.akonadi
  #   kdePackages.akonadi-calendar
  #   kdePackages.akonadi-contacts
  #   kdePackages.akonadi-import-wizard
  #   kdePackages.akonadi-mime
  #   kdePackages.akonadi-search
  #   kdePackages.akonadiconsole
  #   kdePackages.akregator
  #   kdePackages.aurorae
  #   kdePackages.calendarsupport
  #   kdePackages.discover
  #   kdePackages.dolphin-plugins
  #   kdePackages.eventviews
  #   kdePackages.grantleetheme
  #   kdePackages.kaccounts-integration
  #   kdePackages.kaddressbook
  #   kdePackages.kcalendarcore
  #   kdePackages.kdav
  #   kdePackages.kde-cli-tools
  #   kdePackages.kded
  #   kdePackages.kdegraphics-thumbnailers
  #   kdePackages.kdepim-runtime
  #   kdePackages.kdeplasma-addons
  #   kdePackages.kdesu
  #   kdePackages.kdiagram
  #   kdePackages.kholidays
  #   kdePackages.kidentitymanagement
  #   kdePackages.kimap
  #   kdePackages.kldap
  #   kdePackages.kmail
  #   kdePackages.kmail-account-wizard
  #   kdePackages.kmailtransport
  #   kdePackages.kmbox
  #   kdePackages.kmenuedit
  #   kdePackages.kmime
  #   kdePackages.knotifyconfig
  #   kdePackages.kontact
  #   kdePackages.kontactinterface
  #   kdePackages.korganizer
  #   kdePackages.kpimtextedit
  #   kdePackages.ksmtp
  #   kdePackages.ksvg
  #   kdePackages.ktextaddons
  #   kdePackages.ktexttemplate
  #   kdePackages.ktnef
  #   kdePackages.kwayland
  #   kdePackages.libgravatar
  #   kdePackages.libkdepim
  #   kdePackages.libkgapi
  #   kdePackages.libkleo
  #   kdePackages.libksieve
  #   kdePackages.mailcommon
  #   kdePackages.mailimporter
  #   kdePackages.messagelib
  #   kdePackages.mimetreeparser
  #   kdePackages.pimcommon
  #   kdePackages.plasma-integration
  #   kdePackages.plasma-workspace
  #   kdePackages.plasma5support
  #   kdePackages.qtvirtualkeyboard
  #   kdePackages.syntax-highlighting
  # ];

  nixpkgs.config.permittedInsecurePackages = [
    "ventoy-qt5-1.1.18"
  ];

}
