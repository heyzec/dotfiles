{
  pkgs,
  inputs,
  ...
}: {
  programs.hyprland = {
    withUWSM = true; # Otherwise, we will not reach graphical-session.target
    enable = true;
    xwayland.enable = true;
  };

  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = false;
    extraPortals = with pkgs; [
      xdg-desktop-portal-wlr
      xdg-desktop-portal-gtk
      xdg-desktop-portal-hyprland
    ];
    wlr.enable = true;
  };
  systemd.user.services = {
    "wayland-displays" = {
      script = ''
        ${inputs.wayland-displays.packages.${pkgs.stdenv.hostPlatform.system}.default}/bin/wayland-displays --server
      '';
      wantedBy = ["graphical-session.target"];
      after = ["graphical-session.target"];
    };
  };
}
