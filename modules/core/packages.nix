{
  inputs,
  pkgs,
  ...
}: {
  services.mullvad-vpn = {
    enable = true;
    gui.enable = true;
  };

  programs.obs-studio.enable = true;

  environment.systemPackages = with pkgs; [
    pavucontrol
    pinentry-gnome3
    alejandra
    discord
    nautilus
    yt-dlp
    lazydocker
    ripgrep
    lazygit
    dbeaver-bin
    transmission_4-gtk
    imagemagick
    (pkgs.writeShellScriptBin "open-url" (builtins.readFile ../../scripts/open-url.sh))
    signal-desktop
    drawy
  ];
}
