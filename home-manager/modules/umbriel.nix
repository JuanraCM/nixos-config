{ config, inputs, ... }:

let
  ipc = "spawn noctalia msg";
  colors = config.lib.stylix.colors.withHashtag;
in
{
  imports = [ inputs.umbriel.homeModules.default ];

  programs.umbriel = {
    enable = true;
    settings = {
      include.optional.files = [ "~/.config/umbriel/user.toml" ];

      general.autostart = [ "noctalia" ];

      layout = {
        mode = "dwindle";
        gap = 5;
        extent_presets = [
          0.5
          1.0
        ];
        dwindle.preserve_split = true;
        scrolling.default_extent_fraction = 0.5;
      };

      appearance = {
        border_width = 1;
        corner_radius = 10;
        corner_shape = "circular";
        shadow.enabled = false;
        blur.enabled = false;
      };

      colors.border = {
        focused = "${colors.base0D}EE";
        unfocused = "${colors.base03}AA";
      };

      input = {
        mouse.sensitivity = -0.8;
        touchpad.natural_scroll = true;
      };

      window_rule = [
        {
          match.app_id = "^dev\\.noctalia\\.Noctalia$";
          default_floating = true;
          default_floating_size_px = {
            width = 1080;
            height = 920;
          };
        }
      ];

      keybinds = {
        "Mod+Space" = "${ipc} panel-toggle launcher";
        "Mod+S" = "${ipc} panel-toggle control-center";
        "Mod+Comma" = "${ipc} settings-toggle";

        "XF86AudioRaiseVolume" = "${ipc} volume-up";
        "XF86AudioLowerVolume" = "${ipc} volume-down";
        "XF86AudioMute" = "${ipc} volume-mute";
        "XF86MonBrightnessUp" = "${ipc} brightness-up";
        "XF86MonBrightnessDown" = "${ipc} brightness-down";

        "Print" = "${ipc} screenshot-fullscreen";
        "Shift+Print" = "${ipc} screenshot-region";
        "Mod+A" = "${ipc} annotate";
        "Mod+Shift+A" = "${ipc} screenshot-annotate";

        "Mod+Return" = "spawn env GTK_IM_MODULE=simple ghostty";
        "Mod+B" = "spawn chromium";

        "Mod+W" = "window-close";

        "Mod+H" = "window-focus-left";
        "Mod+L" = "window-focus-right";
        "Mod+K" = "window-focus-up";
        "Mod+J" = "window-focus-down";

        "Mod+Shift+H" = "window-move-left";
        "Mod+Shift+L" = "window-move-right";
        "Mod+Shift+K" = "window-move-up";
        "Mod+Shift+J" = "window-move-down";

        "Mod+Shift+F" = "window-toggle-fullscreen";
        "Mod+Alt+F" = "window-toggle-floating";
        "Mod+F" = "window-cycle-primary-extent";

        "Mod+Tab" = "workspace-set-layout toggle dwindle scrolling";

        "Mod+1" = "workspace-switch 1 --create";
        "Mod+2" = "workspace-switch 2 --create";
        "Mod+3" = "workspace-switch 3 --create";
        "Mod+4" = "workspace-switch 4 --create";
        "Mod+5" = "workspace-switch 5 --create";
        "Mod+6" = "workspace-switch 6 --create";
        "Mod+7" = "workspace-switch 7 --create";
        "Mod+8" = "workspace-switch 8 --create";
        "Mod+9" = "workspace-switch 9 --create";
        "Mod+0" = "workspace-switch 10 --create";

        "Mod+Shift+1" = "window-move-to-workspace 1 --create";
        "Mod+Shift+2" = "window-move-to-workspace 2 --create";
        "Mod+Shift+3" = "window-move-to-workspace 3 --create";
        "Mod+Shift+4" = "window-move-to-workspace 4 --create";
        "Mod+Shift+5" = "window-move-to-workspace 5 --create";
        "Mod+Shift+6" = "window-move-to-workspace 6 --create";
        "Mod+Shift+7" = "window-move-to-workspace 7 --create";
        "Mod+Shift+8" = "window-move-to-workspace 8 --create";
        "Mod+Shift+9" = "window-move-to-workspace 9 --create";
        "Mod+Shift+0" = "window-move-to-workspace 10 --create";
      };
    };
  };
}
