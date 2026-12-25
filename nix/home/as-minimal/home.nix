{ inputs, config, ... }:
let
  hostnames = builtins.attrNames inputs.self.nixosConfigurations;
  localHostnames = map (x: x + ".local") hostnames;
in
{
  imports = [
    inputs.self.homeModules.minimal
  ];
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings = {
      "${(builtins.concatStringsSep " " localHostnames) + " *.as.dedyn.io *.mesh"}" = {
        IdentityFile = "~/.ssh/${config.my.sshIdFile}";
        ForwardAgent = true;
        AddKeysToAgent = "yes";
      };
      "github github.com" = {
        ForwardAgent = true;
        HostName = "github.com";
        IdentityFile = "~/.ssh/${config.my.sshIdFile}";
      };
      "*" = {
        ForwardAgent = false;
        AddKeysToAgent = "no";
        Compression = false;
        ServerAliveInterval = 0;
        ServerAliveCountMax = 3;
        HashKnownHosts = false;
        UserKnownHostsFile = "~/.ssh/known_hosts";
        ControlMaster = "no";
        ControlPath = "~/.ssh/master-%r@%n:%p";
        ControlPersist = "no";
      };
    };
  };
  home = {
    file = {
      ".ssh/id_rsa_as.pub".source = ../../../identities/id_rsa_as.pub;
      ".ssh/id_rsa_as-cert.pub".source = ../../../identities/id_rsa_as-cert.pub;
      ".ssh/id_ed25519_as.pub".source = ../../../identities/id_ed25519_as.pub;
      ".ssh/id_ed25519_as-cert.pub".source = ../../../identities/id_ed25519_as-cert.pub;
    };
  };
}
