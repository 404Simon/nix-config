{ config
, pkgs
, ...
}:

# needed to change exec path in /usr/share/wayland-sessions/hyprland.desktop to nix managed hyprland binary

{
  # Create symlink for mocha.conf
  xdg.configFile."hypr/mocha.conf".source = ../resources/hypr/mocha.conf;

  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua";
    xwayland.enable = true;
    systemd.enable = true;
    extraConfig = builtins.readFile ../resources/hypr/hyprland.lua;
  };

  home.packages = with pkgs; [
    hyprpaper
    hypridle
    hyprpicker
    hyprshot
    hyprsunset
    wofi
    sirula # launcher
    brightnessctl
    libnotify # provides notify-send
    playerctl
    networkmanager
  ];

  xdg.configFile."sirula".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nix-config/resources/sirula";

  services.hypridle = {
    enable = true;
    settings = {
      general = {
        lock_cmd = "pidof hyprlock || hyprlock";
        before_sleep_cmd = "loginctl lock-session";
        after_sleep_cmd = "hyprctl dispatch 'hl.dsp.dpms({ action = \"on\" })'";
      };

      listener = [
        {
          timeout = 300;
          on-timeout = "brightnessctl -s set 10";
          on-resume = "brightnessctl -r";
        }
        {
          timeout = 330;
          on-timeout = "loginctl lock-session";
        }
        {
          timeout = 350;
          on-timeout = "hyprctl dispatch 'hl.dsp.dpms({ action = \"off\" })'";
          on-resume = "hyprctl dispatch 'hl.dsp.dpms({ action = \"on\" })'";
        }
        # Uncomment to enable suspend after 420 seconds (7 minutes)
        # {
        #   timeout = 420;
        #   on-timeout = "systemctl suspend";
        # }
      ];
    };
  };

  programs.hyprlock = {
    enable = true;
    package = pkgs.runCommand "hyprlock-wrapped" { } ''
      mkdir -p $out/bin
      ln -s /usr/bin/hyprlock $out/bin/hyprlock
    '';
    settings = {
      source = "$HOME/.config/hypr/mocha.conf";

      "$accent" = "$mauve";
      "$accentAlpha" = "$mauveAlpha";
      "$font" = "JetBrainsMono Nerd Font";

      general = {
        disable_loading_bar = true;
        hide_cursor = true;
      };

      background = [
        {
          monitor = "";
          path = "~/wallpapers/gta/dark/Grassrivers_03.da407d63.jpg";
          blur_passes = 0;
          color = "$base";
        }
      ];

      label = [
        # TIME
        {
          monitor = "";
          text = ''cmd[update:30000] echo "$(date +"%R")"'';
          color = "$text";
          font_size = 90;
          font_family = "$font";
          position = "-30, 0";
          halign = "right";
          valign = "top";
        }
        # DATE
        {
          monitor = "";
          text = ''cmd[update:43200000] echo "$(date +"%A, %d %B %Y")"'';
          color = "$text";
          font_size = 25;
          font_family = "$font";
          position = "-30, -150";
          halign = "right";
          valign = "top";
        }
      ];

      input-field = [
        {
          monitor = "";
          size = "400, 60";
          outline_thickness = 4;
          dots_size = 0.2;
          dots_spacing = 0.2;
          dots_center = true;
          outer_color = "$accent";
          inner_color = "$surface0";
          font_color = "$text";
          fade_on_empty = false;
          placeholder_text = ''<span foreground="##$textAlpha"><i>󰌾 Logged in as </i><span foreground="##$accentAlpha">$USER</span></span>'';
          hide_input = false;
          check_color = "$accent";
          fail_color = "$red";
          fail_text = "<i>$FAIL <b>($ATTEMPTS)</b></i>";
          capslock_color = "$yellow";
          position = "0, 0";
          halign = "center";
          valign = "center";
        }
      ];
    };
  };

  services.hyprsunset = {
    enable = false;
    settings = {
      profile = [
        {
          time = "7:30";
          identity = true;
        }
        {
          time = "22:00";
          temperature = 3500;
        }
      ];
    };
  };

  services.hyprpaper = {
    enable = true;
    settings = {
      splash = false;

      # preload = [
      #   "/home/simon/Bilder/Wallpapers/dark/Grassrivers_03.da407d63.jpg"
      # ];
      #
      # wallpaper = [
      #   ", /home/simon/Bilder/Wallpapers/dark/Grassrivers_03.da407d63.jpg"
      # ];
    };
  };

  services.cliphist.enable = true;

  # Take over the clipboard right after every copy and serve the data from
  # our own process. On Wayland the app that copied keeps owning the
  # selection and has to hand out the data on every paste; some apps
  # (Chromium/web apps, XWayland, Electron) fail at that once they lose
  # focus, which shows up as "paste does nothing until I re-copy it from
  # the cliphist picker". This also keeps the clipboard after the source
  # app is closed.
  services.wl-clip-persist.enable = true;
  systemd.user.packages = [ config.services.mako.package ];
  services.mako = {
    enable = true;
    settings = {
      default-timeout = 5000;
      max-history = 1000;
      "mode=do-not-disturb" = {
        invisible = 1;
      };
    };
  };
}
