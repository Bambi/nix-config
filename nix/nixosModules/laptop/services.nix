_: {
  services = {
    upower.enable = true;
    auto-cpufreq.enable = true;
    # dms-shell enables power-profiles-daemon by default, which conflicts with auto-cpufreq.
    power-profiles-daemon.enable = false;
  };
}
