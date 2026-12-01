{ pkgs, ... }:
{
  services.oo7.enable = true;
  security.pam.services.greetd.oo7.enable = true;

  environment.systemPackages = with pkgs; [
    proton-pass-cli
  ];
  environment.sessionVariables.PROTON_PASS_LINUX_KEYRING = "dbus";
}
