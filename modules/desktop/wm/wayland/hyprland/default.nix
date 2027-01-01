{
  pkgs,
  inputs,
  username,
  ...
}: let
  hyprlandPkg = inputs.hyprnix.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
  portalPkg = inputs.hyprnix.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
in {
  imports = [
    ./waybar.nix
  ];

  environment.systemPackages = [
    (pkgs.writers.writeNuBin
      "window-switcher"
      {}
      (builtins.readFile ./window-switcher.nu))
  ];

  # TODO: stylix
  programs.hyprland = {
    enable = true;
    package = hyprlandPkg;
    portalPackage = portalPkg;
  };

  services.gnome.gnome-keyring.enable = true;

  services.greetd = {
    enable = true;
    settings = let
      session = {
        command = "${hyprlandPkg}/bin/start-hyprland";
        user = username;
      };
    in {
      initial_session = session;
      default_session = session;
    };
  };

  home-manager.users.${username} = {
    xdg.configFile."hypr/plugins/split-monitor-workspaces".source = inputs.split-monitor-workspaces;

    wayland.windowManager.hyprland = {
      enable = true;
      package = null;
      portalPackage = null;
      xwayland.enable = true;
      configType = "lua";
      systemd.variables = ["--all"];
      extraConfig = ''
        package.path = package.path .. ";${inputs.split-monitor-workspaces}/lua/?.lua;"
      '';
      extraLuaFiles."00-common" = ./hyprland.lua;
    };
    programs.hyprshot = {
      enable = true;
      saveLocation = "$HOME/Pictures/Screenshots";
    };
  };
}
