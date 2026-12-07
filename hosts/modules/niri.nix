{
  pkgs,
  ...
}:

{
  programs.niri = {
    enable = true;
  };

  # NixOS gives every systemd unit TZDIR=<tzdata store path>, which niri passes
  # on to everything it launches. Flatpak derives the sandbox timezone by
  # matching the /etc/localtime symlink (-> /etc/zoneinfo/...) against $TZDIR,
  # so the store path makes it fall back to UTC.
  systemd.user.services.niri.environment.TZDIR = "/etc/zoneinfo";

  environment.systemPackages = with pkgs; [
    xwayland-satellite
  ];
}
