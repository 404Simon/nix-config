{ config, lib, ... }:

let
  link =
    path:
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nix-config/resources/${path}";
  rules = link "agents/AGENTS.md";
  skills = lib.mapAttrs' (
    name: _: lib.nameValuePair ".claude/skills/${name}" { source = link "ai/skills/${name}"; }
  ) (builtins.readDir ../resources/ai/skills);
in
{
  xdg.configFile."opencode/AGENTS.md".source = rules;

  home.file = skills // {
    ".claude/AGENTS.md".source = rules;
    ".claude/CLAUDE.md" = {
      text = ''
        @~/.claude/RTK.md
        @~/.claude/AGENTS.md
      '';
      force = true;
    };
  };
}
