{ pkgs, ... }:

let
  # Steam launch option: run-game [--mako-profile NAME] -- %command%
  runGame = pkgs.writeShellApplication {
    name = "run-game";
    text = ''
      mako_profile=""

      while [ $# -gt 0 ]; do
        case "$1" in
          --mako-profile)
            mako_profile="''${2:?--mako-profile requires a value}"
            shift 2
            ;;
          --)
            shift
            break
            ;;
          *)
            echo "run-game: unknown option '$1'" >&2
            exit 2
            ;;
        esac
      done

      if [ $# -eq 0 ]; then
        echo "usage: run-game [--mako-profile NAME] -- COMMAND..." >&2
        exit 2
      fi

      streaming="''${MOONSHINE_CLIENT_WIDTH:-}"

      if [ -z "$streaming" ] && [ -n "$mako_profile" ]; then
        export MAKO_PROFILE="$mako_profile"
        exec mangohud gamemoderun ${pkgs.mako-renderer}/bin/mako-launch "$@"
      fi

      exec mangohud gamemoderun "$@"
    '';
  };
in
{
  environment.systemPackages = with pkgs; [
    prismlauncher
    qbittorrent
    runGame
    telegram-desktop
    wine64
  ];
}
