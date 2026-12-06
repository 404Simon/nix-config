{ pkgs, ... }:

{
  home.packages = [
    (pkgs.makeDesktopItem {
      name = "ladybird";
      desktopName = "Ladybird";
      comment = "Ladybird browser (local build)";
      exec = "/home/simon/dev/ladybird/Build/release/bin/ladybird %U";
      icon = "/home/simon/dev/ladybird/UI/Icons/ladybird.png";
      categories = [
        "Network"
        "WebBrowser"
      ];
      mimeTypes = [
        "text/html"
        "x-scheme-handler/http"
        "x-scheme-handler/https"
      ];
    })
  ];

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "text/html" = "org.qutebrowser.qutebrowser.desktop";
      "x-scheme-handler/http" = "org.qutebrowser.qutebrowser.desktop";
      "x-scheme-handler/https" = "org.qutebrowser.qutebrowser.desktop";
      "x-scheme-handler/about" = "org.qutebrowser.qutebrowser.desktop";
      "x-scheme-handler/unknown" = "org.qutebrowser.qutebrowser.desktop";

      "x-scheme-handler/discord" = "vesktop.desktop";

      "x-scheme-handler/mailto" = "thunderbird.desktop";

      "application/pdf" = "sioyek.desktop";

      "image/png" = "feh.desktop";
      "image/jpeg" = "feh.desktop";
      "image/gif" = "feh.desktop";
      "image/webp" = "feh.desktop";

      "video/mp4" = "mpv.desktop";
      "video/x-matroska" = "mpv.desktop";
      "audio/mpeg" = "mpv.desktop";

      "text/plain" = "nvim.desktop";
    };
  };
}
