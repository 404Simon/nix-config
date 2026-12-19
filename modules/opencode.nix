{ config, pkgs-unstable, ... }:

let
  settings = {
    update = "disable";
    plugins = [ "@dietrichgebert/ponytail" ];

    mcp = {
      degoog = {
        type = "remote";
        url = "https://mcp.search.404simon.de/mcp";
        headers = {
          Authorization = "{file:/home/simon/.config/opencode/secrets/degoog-authorization}";
          "P-Access-Token-Id" = "{file:/home/simon/.config/opencode/secrets/degoog-access-token-id}";
          "P-Access-Token" = "{file:/home/simon/.config/opencode/secrets/degoog-access-token}";
        };
      };

      context7 = {
        type = "local";
        command = [
          "npx"
          "-y"
          "@upstash/context7-mcp"
        ];
        enabled = true;
      };

      medical-mcp = {
        type = "local";
        command = [
          "node"
          "/home/simon/dev/medical-mcp/build/index.js"
        ];
        enabled = false;
      };

      anki = {
        type = "remote";
        url = "http://127.0.0.1:3141/";
        enabled = false;
      };

      zotero-mcp = {
        type = "local";
        command = [
          "uvx"
          "--from"
          "git+https://github.com/404Simon/zotero-mcp"
          "zotero-mcp"
        ];
        enabled = false;
      };
      wikicfp-mcp = {
        type = "local";
        command = [
          "uvx"
          "--from"
          "git+https://github.com/404Simon/wikicfp-mcp"
          "wikicfp-mcp"
        ];
        enabled = false;
      };
      research-mcp = {
        type = "local";
        command = [
          "uvx"
          "--from"
          "git+https://github.com/404Simon/research-mcp"
          "research-mcp"
        ];
        enabled = false;
      };
      nixos = {
        type = "local";
        command = [
          "nix"
          "run"
          "github:utensils/mcp-nixos"
          "--"
        ];
      };
    };
  };
in
{
  xdg.configFile = {
    "opencode/skills".source =
      config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nix-config/resources/opencode/skills";

    "opencode/opencode.json".source = (pkgs-unstable.formats.json { }).generate "opencode.json" (
      {
        "$schema" = "https://opencode.ai/config.json";
      }
      // settings
    );
  };

  programs.opencode = {
    enable = true;
    package = pkgs-unstable.opencode;
  };
}
