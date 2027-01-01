{ pkgs, ... }:

let
  mkWebApp =
    { name
    , url
    , comment ? null
    , icon ? null
    , categories ? [ "Network" ]
    }:
    pkgs.makeDesktopItem {
      inherit name categories;
      desktopName = name;
      exec = "${pkgs.ungoogled-chromium}/bin/chromium --app=\"${url}\"";
      comment = if comment != null then comment else "Web App: ${name}";
      icon = if icon != null then icon else "web-browser";
    };
in
{
  home.packages = [
    (mkWebApp {
      name = "Google Calendar";
      url = "https://calendar.google.com";
    })
    (mkWebApp {
      name = "Google Maps";
      url = "https://maps.google.com";
    })
    (mkWebApp {
      name = "Immich";
      url = "https://immich.404simon.de/photos";
    })
    (mkWebApp {
      name = "OpenCloud";
      url = "https://cloud.5imon.de";
    })
    (mkWebApp {
      name = "Paperless";
      url = "https://paperless.404simon.de";
    })
    (mkWebApp {
      name = "Campo";
      url = "https://www.campo.fau.de";
    })
    (mkWebApp {
      name = "Overleaf";
      url = "https://www.overleaf.com/";
    })
    (mkWebApp {
      name = "Geogebra";
      url = "https://www.geogebra.org/classic?lang=en";
    })
    (mkWebApp {
      name = "Chess";
      url = "https://www.chess.com/play/online";
    })
    (mkWebApp {
      name = "Splitify";
      url = "https://splitify.404simon.de/groups";
    })
    (mkWebApp {
      name = "News";
      url = "https://news.404simon.de";
    })
    (mkWebApp {
      name = "ChatGPT";
      url = "https://chatgpt.com/";
    })
    (mkWebApp {
      name = "LLM";
      url = "https://llm.404simon.de/";
    })
    (mkWebApp {
      name = "eBay";
      url = "https://ebay.de/";
    })
    (mkWebApp {
      name = "Grafana";
      url = "https://mon.404simon.de/";
    })
    (mkWebApp {
      name = "T3 Code";
      url = "http://localhost:3773/";
    })
    (mkWebApp {
      name = "Wegzoll";
      url = "https://wegzoll.404simon.de/";
    })
  ];
}
