{
  config,
  inputs,
  ...
}:

{
  imports = [
    inputs.noctalia.homeModules.default
  ];

  programs.noctalia = {
    enable = true;

    settings = {
      shell = {
        font_family = "Noto Sans";
        settings_show_advanced = true;
        launcher.categories = false;
        panel.shadow = false;
        button_borders = false;
        card_borders = false;
        input_borders = false;
        popup_borders = false;
      };

      osd = {
        border = false;
        orientation = "vertical";
        position_vertical = "top_right";
        scale = 0.75;
      };

      audio.enable_power_sounds = false;

      theme = {
        mode = "dark";
      };

      location.auto_locate = true;

      wallpaper.default.path = "${config.home.homeDirectory}/Pictures/Wallpapers/background-rose-pine.png";

      bar.default = {
        start = [ "workspaces" ];
        center = [
          "clock"
          "media"
          "pulse"
        ];
        end = [
          "tray"
          "notifications"
          "network"
          "bluetooth"
          "volume"
          "sysmon"
          "battery"
        ];
        margin_edge = 5;
        margin_ends = 5;
        radius = 25;
        shadow = false;
        widget_spacing = 10;
      };

      widget = {
        workspaces = {
          label_source = "name";
          labels_only_when_occupied = true;
          scale = 0.75;
          style = "minimal";
        };

        media = {
          hide_when_no_media = true;
        };

        network = {
          show_label = false;
        };

        volume = {
          show_label = false;
        };

        sysmon = {
          show_value = true;
          visualization = "none";
        };

        pulse = {
          type = "lowcache/claude-companion:pulse";
        };
      };

      desktop_widgets.enabled = false;
      lockscreen_widgets.enabled = false;

      plugins = {
        enabled = [
          "noctalia/translator"
          "noctalia/bitwarden"
        ];
      };

      keybinds = {
        validate = [
          "Return"
          "KP_Enter"
        ];
        down = [
          "Down"
          "Ctrl+n"
        ];
        up = [
          "Up"
          "Ctrl+p"
        ];
      };
    };
  };

  home.file."Pictures/Wallpapers/background-tokyo-night.png" = {
    source = ./background-tokyo-night.png;
  };

  home.file."Pictures/Wallpapers/background-rose-pine.png" = {
    source = ./background-rose-pine.png;
  };

  # Symlink claude-companion plugin files to its canonical folder
  home.file.".local/share/noctalia/plugins/claude-companion" = {
    source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.local/state/noctalia/plugins/materialized/community/claude-companion";
  };
}
