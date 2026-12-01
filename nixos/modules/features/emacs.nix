{ inputs, pkgs, ... }:
{
  nixpkgs.overlays = [ inputs.emacs-overlay.overlays.default ];

  services.emacs = {
    enable = true;
    defaultEditor = true;
    startWithGraphical = true;
    package = pkgs.emacs-unstable-pgtk.pkgs.withPackages (
      epkgs: with epkgs; [
        jinx
        treesit-grammars.with-all-grammars
      ]
    );
  };

  environment.systemPackages = with pkgs; [
    hunspellDicts.en_US
    hunspellDicts.pl_PL
  ];
}
