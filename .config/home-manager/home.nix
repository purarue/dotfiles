{ config, pkgs, ... }:


# actual (name of the budgeting tool) configuration
let
  actualDataDir = "${config.home.homeDirectory}/.local/share/budget-data";
  actualCfgDir  = "${config.home.homeDirectory}/.config/actual";

  actualCfgFile = pkgs.writeText "actual.json" (builtins.toJSON {
    dataDir = actualDataDir;
    hostname = "127.0.0.1";
    port = 5006;
    serverFiles = "${actualDataDir}/server-files";
    userFiles   = "${actualDataDir}/user-files";
  });
in
{
  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = "hex";
  home.homeDirectory = "/home/hex";

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "26.05"; # Please read the comment before changing.

  # The home.packages option allows you to install Nix packages into your
  # environment.
  home.packages = [
    # I no longer actually install stuff here!
  ];

  # Home Manager is pretty good at managing dotfiles. The primary way to manage
  # plain files is through 'home.file'.
  home.file = {

    # actual setup
    ".local/share/budget-data/server-files/.keep" = { text = ""; };
    ".local/share/budget-data/user-files/.keep"  = { text = ""; };
    ".config/actual/actual.json".source = actualCfgFile;

    # # Building this configuration will create a copy of 'dotfiles/screenrc' in
    # # the Nix store. Activating the configuration will then make '~/.screenrc' a
    # # symlink to the Nix store copy.
    # ".screenrc".source = dotfiles/screenrc;

    # # You can also set the file content immediately.
    # ".gradle/gradle.properties".text = ''
    #   org.gradle.console=verbose
    #   org.gradle.daemon.idletimeout=3600000
    # '';
  };

  # Home Manager can also manage your environment variables through
  # 'home.sessionVariables'. These will be explicitly sourced when using a
  # shell provided by Home Manager. If you don't want to manage your shell
  # through Home Manager then you have to manually source 'hm-session-vars.sh'
  # located at either
  #
  #  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  ~/.local/state/nix/profiles/profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  /etc/profiles/per-user/hex/etc/profile.d/hm-session-vars.sh
  #

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
