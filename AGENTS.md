# AGENTS.md

This machine runs **NixOS**, built from the flake in `~/nixos-config`. It tracks `nixos-unstable`. Run `nixos-version` for the exact version.

This file sits in the repo root and is also symlinked to `~/AGENTS.md` on every host. Edit it in either place to change the copy in the repo.

## Hosts

The flake builds two variants from the same base:

| Host      | Machine                                   |
| --------- | ----------------------------------------- |
| `desktop` | Gaming/streaming desktop (AMD GPU)        |
| `slim7`   | Laptop (Lenovo Slim 7, AMD NPU)           |

The NixOS hostname matches the flake output name, so run `hostname` to see which variant is active.

## Layout

```
flake.nix                 # inputs; builds nixosConfigurations.{desktop,slim7}
system/modules/           # NixOS modules shared by every host
hosts/<host>/             # configuration.nix + hardware-configuration.nix
hosts/<host>/modules/     # NixOS modules for that host only
home-manager/home.nix     # Home Manager entry for the user
home-manager/modules/     # user-level config shared by every host
```

Every module directory has a `default.nix` that imports its siblings. **When you add a module, add it to that directory's `default.nix`.** The flake passes `inputs`, `hostname`, `username`, `stateVersion` and `pkgsStable` (nixpkgs stable) as module arguments.

## Changing the configuration

1. Edit the files under `~/nixos-config`. Files Nix generates under `~/.config` are read-only links into the Nix store, so edit their source in the repo instead.
2. A new file is not part of the flake until git tracks it: run `git add` on it.
3. Apply the change with `nh os test` (it builds the current host). To only check that it builds, run `nh os build`.
4. Update inputs with `nix flake update`.

## Guidelines

- Always test a config change with `nh os test` instead of creating a new generation. It activates the change without adding a boot entry, and a reboot undoes it. Run `nh os switch` only when the user asks for it.
- Add a comment only when it is truly necessary, and keep it as short as possible.
- Before updating the Noctalia config, run `noctalia config export` and compare it with `home-manager/modules/noctalia/`. It includes changes made in the settings UI, which override the Nix values.
- Generate new wallpapers with [`nix-wallpaper`](https://github.com/lunik1/nix-wallpaper), using colors from the active Stylix scheme. Save them as `home-manager/modules/noctalia/background-<scheme>.png`.

## Controlling the running session

The desktop is Hyprland with the noctalia shell on top. Both have CLIs; read their help before you use them:

- `hyprctl --help`: windows, workspaces, monitors, dispatchers, and config reload (`hyprctl reload`). Add `-j` for JSON output.
- `noctalia msg --help`: shell actions such as volume, brightness, Bluetooth, Wi-Fi, wallpaper, color scheme, bar and dock, power profile, session, notifications and clipboard.

Changes made through these CLIs last only for the running session. Make a change permanent in the Nix modules (`home-manager/modules/hyprland/` or `home-manager/modules/noctalia/`).
