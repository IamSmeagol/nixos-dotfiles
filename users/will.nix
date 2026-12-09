{
  config,
  pkgs,
  host,
  ...
}:

let
  configs = {
    tmux = "tmux";
    qtile = "qtile";
    nvim = "nvim";
    alacritty = "alacritty";
    espanso = "espanso";
  };
  aliases = {
    btw = "echo i use nixos btw";
    build = "sudo nixos-rebuild switch --flake ~/nixos-dotfiles";
    update = "nix flake update --flake ~/nixos-dotfiles";
    upgrade = "update && build";
    waylandcraft = "prismlauncher --launch 26.1.2-wayland-craft";
  };

  dotfiles = "${config.home.homeDirectory}/nixos-dotfiles/config";
  create_symlink = path: config.lib.file.mkOutOfStoreSymlink path;
in
{
  home.username = "will";
  home.homeDirectory = "/home/will";
  home.stateVersion = "25.11";

  xsession.numlock.enable = true;

  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "Smeagol";
        email = "thesmeagol360@gmail.com";
      };
    };
  };

  programs.zoxide.enable = true;
  programs.zoxide.options = [ "--cmd cd" ];
  programs.bash = {
    enable = true;
    shellAliases = aliases;
  };

  programs.fish = {
    enable = true;
    shellAliases = aliases;
    functions.espanso-toggle = ''
      if systemctl --user is-active --quiet espanso
          systemctl --user stop espanso
      else
          systemctl --user start espanso
      end
    '';
    functions.nix-shell = ''
      command nix-shell --run fish $argv
    '';
  };

  programs.rofi.enable = true;
  programs.rofi.theme = "${pkgs.rofi}/share/rofi/themes/Arc-Dark.rasi";

  xdg.configFile = builtins.mapAttrs (name: subpath: {
    source = create_symlink "${dotfiles}/${subpath}";
    recursive = true;
  }) configs;
  xdg.desktopEntries.anki = {
    name = "Anki";
    comment = "An intelligent spaced-repetition memory training program";
    exec = "env QTWEBENGINE_FORCE_USE_GBM=0 anki %f";
    genericName = "Flashcards";
    icon = "anki";
    categories = [
      "Education"
      "Languages"
      "Qt"
    ];
    terminal = false;
    mimeType = [
      "application/x-colpkg"
      "application/x-apkg"
      "application/x-anki"
      "application/x-ankiaddon"
      "application/vnd.anki"
    ];

  };

  home.packages = with pkgs; [
    neovim
    ripgrep
    nil
    nixpkgs-fmt
    gcc
    fd
    cargo
    pandoc
    jq
    lazygit
    btop-rocm
    duf
    tldr
    tree-sitter
    unzip
    rofi
    flameshot
    jellyfin-desktop
    osu-lazer-bin
    vlc
    makemkv
    abcde
    flac
    wine
    ddrescue
    prismlauncher
    nmap
    fish
    obs-studio
    screenkey
    obsidian
    maim
    octaveFull
    libreoffice-qt
    hunspell
    hunspellDicts.en_US
    libratbag
    piper
    xdotool
    radare2
    tmux
    deadlock-mod-manager
  ];
  services.easyeffects.enable = true;
  services.easyeffects.preset = {
    input = "MicPreset";
  };
}
