{
  pkgs,
  inputs,
  ...
}: let
  emacsPackage = pkgs.emacsWithPackagesFromUsePackage {
    package = pkgs.emacs-unstable-pgtk;

    config = ./init.el;
    defaultInitFile = true;
    alwaysEnsure = true;

    extraEmacsPackages = epkgs: [
      epkgs.meow
      epkgs.avy
      epkgs.magit
      epkgs.consult
      epkgs.vertico
      epkgs.orderless
      epkgs.marginalia
      epkgs.corfu

      epkgs.envrc

      epkgs.catppuccin-theme

      epkgs.nix-ts-mode
      epkgs.sly
      epkgs.sly-asdf
      epkgs.sly-quicklisp
      epkgs.paredit
      epkgs.rainbow-delimiters
      epkgs.macrostep
      (epkgs.treesit-grammars.with-grammars (grammars: [grammars.tree-sitter-nix]))
    ];
  };
in {
  nixpkgs.overlays = [
    inputs.emacs-overlay.overlays.default
  ];

  services.emacs = {
    enable = true;
    package = emacsPackage;
  };

  environment.systemPackages = [
    emacsPackage
    pkgs.ripgrep
    pkgs.nixd
    pkgs.sbcl
  ];
}
