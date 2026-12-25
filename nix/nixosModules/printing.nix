{ config, pkgs, ... }:
let
  dcp-7010-ppd = builtins.fetchurl {
    url = "https://openprinting.org/ppds/Brother-DCP-7010-hl1250.ppd";
    name = "brother-dcp-7010.ppd";
    sha256 = "sha256-rVpCeYA06R+1aCvKUOAR+NSXw4kH8I484GDH02SUKQY=";
  };
  allUsers = builtins.attrNames config.users.users;
  normalUsers = builtins.filter (user: config.users.users.${user}.isNormalUser) allUsers;
in
{
  services = {
    printing = {
      enable = true;
      drivers = [
        (pkgs.writeTextDir "share/cups/model/dcp-7010.ppd" dcp-7010-ppd)
        pkgs.canon-cups-ufr2
        pkgs.cnijfilter2
        pkgs.gutenprint
      ];
    };
    udev.packages = [ pkgs.sane-airscan ];
  };
  hardware.sane = {
    enable = true;
    extraBackends = [ pkgs.sane-airscan ];
  };

  # To install printers manually
  programs.system-config-printer.enable = true;
  # add all users to group scanner and lp
  users.groups.scanner.members = normalUsers;
  users.groups.lp.members = normalUsers;
}
