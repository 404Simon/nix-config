{ config, pkgs, ... }:

{
  imports = [
    ./modules/packages.nix
    ./modules/shell.nix
    ./modules/android.nix
    ./modules/neovim.nix
    ./modules/git.nix
    ./modules/tmux.nix
    # ./modules/ghostty.nix
    ./modules/foot.nix
    ./modules/hyprland.nix
    ./modules/rumdl.nix
    ./modules/opencode.nix
    ./modules/agents.nix
    ./modules/emoji-picker.nix
    ./modules/mukke.nix
    ./modules/hytte.nix
    ./modules/better-mic.nix
    ./modules/mpv.nix
    ./modules/qutebrowser.nix
    ./modules/xdg.nix
    ./modules/wallpaper-slideshow.nix
    ./modules/simple-notifier.nix
    ./modules/syncthing.nix
    ./modules/sioyek.nix
    ./modules/webapps.nix
  ];

  nixpkgs.config = {
    allowUnfree = true;
    permittedInsecurePackages = [ "firefox-esr-140-bin-unwrapped-140.17.0esr" ];
  };

  targets.genericLinux.enable = true;

  nix.gc = {
    automatic = true;
    options = "--delete-older-than 10d";
    persistent = true;
  };

  home.username = "simon";
  home.homeDirectory = "/home/simon";

  programs.home-manager.enable = true;
  home.stateVersion = "25.11";
}
