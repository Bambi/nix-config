{ pkgs, ... }: {
  programs.opencode = {
    enable = true;
    settings = {
      shell = pkgs.lib.getExe pkgs.fish;
      autoshare = false;
    };
  };
}
