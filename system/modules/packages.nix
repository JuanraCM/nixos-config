{ pkgs, pkgsStable, ... }:

{
  documentation.doc.enable = false;

  environment.systemPackages = with pkgs; [
    gnome-keyring

    # LSPs
    lua-language-server
    nil

    # System tools
    alsa-utils
    bitwarden-cli
    bluetui
    btop
    claude-code
    pkgsStable.devenv
    fzf
    gcc
    gh
    herdr-core
    herdr-desktop
    jq
    libnotify
    lsof
    nautilus
    neovim
    nodejs
    obsidian
    pavucontrol
    pi-coding-agent
    playerctl
    python3
    r2modman
    ripgrep
    ruby
    spotify
    stow
    tmux
    tree-sitter
    unzip
    vesktop
    vlc
    wl-clipboard
    worktrunk
    wt
    zip
    zoxide
  ];
}
