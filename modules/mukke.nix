{ mukke, ... }:

{
  home.packages = [ mukke ];

  systemd.user.services.mukke = {
    Unit.Description = "mukke player";
    Service = {
      ExecStart = "${mukke}/bin/mukke daemon";
      Restart = "on-failure";
    };
    Install.WantedBy = [ "default.target" ];
  };
}
