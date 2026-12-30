{ hytte, ... }:

{
  home.packages = [ hytte ];

  systemd.user.services.hytte = {
    Unit.Description = "Hytte sync and reminders";
    Service = {
      ExecStart = "${hytte}/bin/hytte daemon";
      Restart = "on-failure";
    };
    Install.WantedBy = [ "default.target" ];
  };
}
