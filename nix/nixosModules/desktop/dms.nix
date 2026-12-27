{ lib, pkgs, ... }: {
  programs.dux-shell = {
    enable = true;

    systemd = {
      enable = true; # Systemd service for auto-start
      restartIfChanged = true; # Auto-restart dms.service when dux-shell changes
    };
  };

  # Calendar backend for Dux Shell (matugen and cava are now bundled by default)
  environment.systemPackages = [ pkgs.khal ];

  programs.niri.enable = true;

  # Keep DMS tied to the Niri session, not a different desktop session.
  systemd.user.services.dms = {
    after = [ "niri.service" ];
    requisite = [ "niri.service" ];
    partOf = lib.mkForce [ "niri.service" ];
    unitConfig.ConditionEnvironment = "XDG_CURRENT_DESKTOP=niri";
  };
}
