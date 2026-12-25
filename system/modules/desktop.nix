{ inputs, pkgs, ... }:

{
  imports = [ inputs.umbriel.nixosModules.default ];

  services.displayManager.noctalia-greeter = {
    enable = true;
    settings = {
      cursor.size = 24;
      appearance = {
        hide_logo = true;
      };
    };
    cursorTheme = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Classic";
    };
  };

  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
    ];
  };

  programs.hyprland = {
    enable = true;
    withUWSM = true;
  };

  programs.umbriel.enable = true;

  services.gvfs.enable = true;

  programs.kdeconnect = {
    enable = true;
  };
}
