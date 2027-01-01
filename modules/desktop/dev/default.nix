{
  pkgs,
  inputs,
  username,
  ...
}: {
  imports = [
    ./emacs
    ./agents.nix
  ];

  home-manager.users.${username} = {
    home.sessionVariables.EDITOR = "code";

    programs.git = {
      enable = true;
      settings = {
        user = {
          name = "sheridanchris";
          email = "christiansheridan@outlook.com";
        };
      };
      signing = {
        key = "85BC3B03CAF4E5CD";
        signByDefault = true;
      };
    };
    programs.gh = {
      enable = true;
      extensions = [pkgs.gh-dash];
    };
  };
}
