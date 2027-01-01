{
  inputs,
  pkgs,
  ...
}: {
  environment.systemPackages = with pkgs; [
    codex
    claude-code
    inputs.autolith.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  imports = [
    inputs.t3code-nix.nixosModules.default
  ];

  programs.t3code = {
    enable = true;
    channel = "nightly";
    providers = [
      "codex"
      "claude"
    ];
  };
}
