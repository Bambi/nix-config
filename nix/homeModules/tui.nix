# More terminal user configuration
{ pkgs, inputs, ... }: {
  imports = [
    inputs.nvf.homeManagerModules.default
    ./common/bash.nix
    ./common/kakoune.nix
    ./common/tmux
    ./common/dev.nix
    ./common/nvim.nix
    ./common/bottom.nix
    ./common/git
    ./common/nnn.nix
    ./common/starship
    ./common/taskwarrior.nix
    ./common/nb.nix
    ./common/nix.nix
    ./common/navi.nix
    ./common/ai.nix
  ]; # ++ pkgs.lib.optionals config.home.my.bash [ ./common/bash.nix ];

  # enable unfree packages
  nixpkgs.config.allowUnfree = true;

  home = {
    packages = with pkgs; [
      devenv
      pv
      just
      age
      ssh-to-age
      sops
      assh
      glow
      jq
      keychain
      tree
      diffsitter
      superfile
      editorconfig-core-c
      # joshuto
      kmon
      trippy
      moor
      solo2-cli
      libfido2
      clipboard-jh
      distrobox
      nerd-fonts.fira-code
      nushell
      bitwarden-cli
      cpufetch
      # docs
      zk
      # archives
      unzip
      zip
      p7zip
      unrar
      # compression
      gzip
      bzip2
      xz
      lz4
    ];

    file.".config/zk/config.toml".text = ''
      [notebook]
      dir = "~/.technotes/notes"
    '';
  };

  programs = {
    direnv = {
      enable = true;
      config = {
        # whitelist.prefix = [ "${config.homeDirectory}/dev" ];
        whitelist.prefix = [ "/home/as/dev" ];
      };
      nix-direnv.enable = true;
      # On désactive l'intégration par défaut qui utilise --on-event fish_prompt
      enableFishIntegration = false;
    };
  };

  fonts.fontconfig.enable = true;
  xdg.configFile."glow/glow.yml".text =
    ''
      # show local files only; no network (TUI-mode only)
      local: true
      # mouse support (TUI-mode only)
      mouse: true
      # use pager to display markdown
      pager: true
      # word-wrap at width
      # width: 80
    '';

  editorconfig = {
    enable = true;
    settings = {
      "*" = {
        charset = "utf-8";
        end_of_line = "lf";
        trim_trailing_whitespace = true;
        insert_final_newline = true;
        indent_style = "space";
        indent_size = 4;
      };
      "Makefile,configure" = {
        ident_style = "tab";
      };
    };
  };
}
