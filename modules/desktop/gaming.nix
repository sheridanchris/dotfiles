{
  pkgs,
  inputs,
  ...
}: {
  programs.gamescope.enable = true;
  programs.gamemode.enable = true;
  programs.steam = {
    enable = true;
    extraCompatPackages = with pkgs; [
      proton-ge-bin
      inputs.proton-cachyos.packages.${pkgs.system}.default
    ];
  };
  environment.systemPackages = with pkgs; [
    (retroarch.withCores (cores:
      with libretro; [
        mgba
        citra
      ]))
    (prismlauncher.override {
      jdks = [
        jdk8
        jdk11
        jdk17
        jdk25
        jdk
      ];
    })

    azahar
    heroic
    lutris
    protonup-qt
    protontricks
  ];
}
