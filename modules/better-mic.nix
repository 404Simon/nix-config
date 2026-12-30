{ better-mic, ... }:

{
  imports = [ better-mic.homeModules.default ];

  services.better-mic.enable = false;
}
