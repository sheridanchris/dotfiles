{
  pkgs,
  inputs,
  username,
  ...
}: {
  programs.gamescope = {
    enable = true;
    capSysNice = true;
  };
  programs.gamemode = {
    enable = true;
    enableRenice = true;
  };
  programs.steam = {
    enable = true;
    gamescopeSession.enable = true;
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

    umu-launcher
    (bottles.override {removeWarningPopup = true;})

    azahar
    heroic
    protonup-qt
    protontricks

    amethyst-mod-manager
    # inputs.amethyst-mod-manager.packages.${pkgs.system}.default

    python3
    zenity
  ];

  networking.hosts = {
    "127.0.0.1 cod-assets.cdn.callofduty.com" = ["1 cod-assets.cdn.callofduty.com"];
  };

  home-manager.users.${username} = {
    programs.prismlauncher = {
      enable = true;
      package = pkgs.prismlauncher.override {
        jdks = [
          pkgs.jdk8
          pkgs.jdk11
          pkgs.jdk17
          pkgs.jdk25
          pkgs.jdk
        ];
      };
    };
    stylix.targets.prismlauncher = {
      enable = true;
      colors.enable = true;
    };
  };
}
