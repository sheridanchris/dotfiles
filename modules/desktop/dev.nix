{
  pkgs,
  inputs,
  username,
  ...
}: {
  environment.systemPackages = with pkgs; [
    claude-code
  ];

  programs.t3code = {
    enable = true;
    channel = "nightly";
    providers = [
      "claude"
      "codex"
    ];
  };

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
    programs.vscode = {
      enable = true;
      package = pkgs.vscode.fhs;
      profiles.default.userSettings = {
        "editor.mouseWheelZoom" = true;
        "editor.semanticHighlighting.enabled" = true;
        "editor.bracketPairColorization.enabled" = true;
        "editor.guides.bracketPairs" = "active";
        "editor.guides.bracketPairsHorizontal" = true;

        "FSharp.inlayHints.parameterNames" = false;
        "FSharp.inlayHints.typeAnnotations" = false;
        "FSharp.pipelineHints.enabled" = false;

        "editor.fontFamily" = "CommitMono";

        "workbench.colorTheme" = "Catppuccin Mocha";
        "workbench.iconTheme" = "vscode-icons";
      };
    };
    # stylix.targets.vscode = {
    #   enable = true;
    #   colors.enable = true;
    #   fonts.enable = true;
    # };
  };
}
