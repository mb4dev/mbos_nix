{ pkgs, ... }: {
  environment.systemPackages = [ pkgs.distrobox ];

  environment.sessionVariables = {
    DISTROBOX_CONTAINER_MANAGER = "podman";
  };

#   systemd.user.services.distrobox-latex = {
#     description = "Auto-create LaTeX distrobox using Podman";
#     wantedBy = [ "default.target" ];
#     serviceConfig = {
#       Type = "oneshot";
#       # Usa esplicitamente Podman
#       ExecStart = "${pkgs.distrobox}/bin/distrobox create --name latex-env --image docker.io/library/fedora:latest --yes --no-start --additional-flags '--runtime /run/user/1000/podman/podman.sock' || true";
#       RemainAfterExit = true;
#     };
#     environment = {
#       DISTROBOX_CONTAINER_MANAGER = "podman";
#     };
#   };
}