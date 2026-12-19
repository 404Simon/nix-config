{ config, ... }:

let
  rules = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nix-config/resources/agents/AGENTS.md";
in
{
  xdg.configFile."opencode/AGENTS.md".source = rules;

  home.file = {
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
