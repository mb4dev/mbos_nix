{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [ chezmoi git ];

  systemd.user.services.chezmoi-init = {
    description = "Prima configurazione chezmoi";
    wantedBy = [ "default.target" ];
    path = [ pkgs.git ];

    unitConfig.ConditionPathExists = "!%h/.local/share/chezmoi";

    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${pkgs.chezmoi}/bin/chezmoi init --apply https://github.com/mb4dev/dotfiles.git";
      Restart = "on-failure";
      RestartSec = 10;
    };
  };
}