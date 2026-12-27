{
  inputs,
  pkgs,
  username,
  ...
}: {
  environment.systemPackages = with pkgs; [
    feh
    mpv
    libreoffice
    calibre
    inputs.books.packages.${pkgs.stdenv.hostPlatform.system}.default

    # unar
    kdePackages.ark
  ];
  xdg.mime.defaultApplications = {
    "image/*" = "feh.desktop";
    "video/*" = "mpv.desktop";
    "audio/*" = "mpv.desktop";
    "application/pdf" = "org.pwmt.zathura.desktop";
    "application/vnd.oasis.opendocument.text" = "libreoffice-writer.desktop";
    "application/vnd.openxmlformats-officedocument.wordprocessingml.document" = "libreoffice-writer.desktop";
    "application/msword" = "libreoffice-writer.desktop";
    "inode/directory" = "org.gnome.Nautilus.desktop";
  };

  home-manager.users.${username} = {
    programs.zathura = {
      enable = true;
      options = {
        guioptions = "none";
        pages-per-row = 1;
        page-padding = 1;
      };
      mappings = {
        J = "zoom out";
        K = "zoom in";
      };
    };
    stylix.targets.zathura = {
      enable = true;
      colors.enable = true;
    };
  };
}
