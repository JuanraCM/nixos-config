{ config, ... }:

{
  # Out-of-store link so edits to ~/AGENTS.md land in the repo, and vice versa.
  home.file."AGENTS.md".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nixos-config/AGENTS.md";
}
