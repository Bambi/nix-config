{ lib, ... }: {
  programs.dms-shell = {
    enable = true;

    systemd = {
      enable = true;             # Systemd service for auto-start
      restartIfChanged = true;   # Auto-restart dms.service when dms-shell changes
    };

    # Core features
    enableSystemMonitoring = true;     # System monitoring widgets
    enableVPN = false;                 # VPN management widget
    enableDynamicTheming = true;       # Wallpaper-based theming (matugen)
    enableAudioWavelength = true;      # Audio visualizer (cava)
    enableCalendarEvents = true;       # Calendar integration (khal)
  };
  programs.niri.enable = true;

  # Keep DMS tied to the Niri session, not a different desktop session.
  systemd.user.services.dms = {
    after = [ "niri.service" ];
    requisite = [ "niri.service" ];
    partOf = lib.mkForce [ "niri.service" ];
    unitConfig.ConditionEnvironment = "XDG_CURRENT_DESKTOP=niri";
  };
}
