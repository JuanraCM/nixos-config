{ pkgs, username, ... }:

let
  moonshineGamescope = pkgs.writeShellApplication {
    name = "moonshine-gamescope";
    text = ''
      if [ -n "''${MOONSHINE_CLIENT_WIDTH:-}" ]; then
        exec gamescope \
          -f \
          -W "$MOONSHINE_CLIENT_WIDTH" -H "$MOONSHINE_CLIENT_HEIGHT" \
          -w "$MOONSHINE_CLIENT_WIDTH" -h "$MOONSHINE_CLIENT_HEIGHT" \
          -r "$MOONSHINE_CLIENT_FRAMERATE" \
          -- "$@"
      else
        exec "$@"
      fi
    '';
  };
in
{
  services.moonshine = {
    enable = true;
    user = username;
    firewallInterfaces = [ "enp5s0" ];
    settings = {
      application = [
        {
          title = "Steam";
          command = [
            "/run/current-system/sw/bin/steam"
            "steam://open/bigpicture"
          ];
        }
        {
          title = "Shutdown";
          command = [
            "/run/current-system/sw/bin/systemctl"
            "poweroff"
          ];
        }
      ];
      application_scanner = [
        {
          type = "steam";
          library = "$HOME/.local/share/Steam";
          command = [
            "/run/current-system/sw/bin/steam"
            "-bigpicture"
            "steam://rungameid/{game_id}"
          ];
        }
      ];
    };
  };

  environment.systemPackages = [ moonshineGamescope ];

  # Moonshine apps run outside an active session, so polkit would ask for a password.
  security.polkit.extraConfig = ''
    polkit.addRule(function(action, subject) {
      if ((action.id == "org.freedesktop.login1.power-off" ||
           action.id == "org.freedesktop.login1.power-off-multiple-sessions") &&
          subject.user == "${username}") {
        return polkit.Result.YES;
      }
    });
  '';

  # Moonshine's startup health check needs /dev/dri render nodes. Load amdgpu in the
  # initrd so they exist before the service starts at boot.
  hardware.amdgpu.initrd.enable = true;

  # Moonshine's 60-moonshine.rules opens every uhid hidraw node to the user, which includes
  # BlueZ controllers. Steam then reads xpadneo pads through hidraw (spoofed as a wired 360 pad)
  # and gets no input. Restore the default root-only access so Steam falls back to evdev.
  # Moonshine's own uhid pads ("Moonshine XOne controller", ...) keep their access.
  # Must sort after 60-moonshine.rules and before 73-seat-late.rules.
  services.udev.packages = [
    (pkgs.writeTextDir "lib/udev/rules.d/72-xpadneo-hidraw.rules" ''
      SUBSYSTEM!="hidraw", GOTO="xpadneo_hidraw_end"
      ATTRS{uevent}=="*HID_NAME=Moonshine *", GOTO="xpadneo_hidraw_end"
      KERNELS=="0005:045E:*", TAG-="uaccess", GROUP="root", MODE="0600"
      LABEL="xpadneo_hidraw_end"
    '')
  ];

  networking = {
    interfaces = {
      enp5s0 = {
        wakeOnLan.enable = true;
      };
    };
    firewall.allowedUDPPorts = [ 9 ];
  };
}
