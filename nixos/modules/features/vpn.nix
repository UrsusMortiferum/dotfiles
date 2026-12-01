{ pkgs, ... }: {
  # TODO: Think about migrating to CLI
  environment.systemPackages = [ pkgs.proton-vpn ];
}
