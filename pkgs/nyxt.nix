{
  appimageTools,
  fetchurl,
}: let
  pname = "nyxt";
  version = "5.4.0";

  src = fetchurl {
    url = "https://github.com/atlas-engineer/nyxt/releases/download/${version}/Nyxt-${version}-x86_64.AppImage";
    sha256 = "sha256-K9LTHNXSGyN+ArruUnRh42mQN4QQ9OMgfOp+GI4Wk5U=";
  };

  appimageContents = appimageTools.extract {inherit pname version src;};
in
  appimageTools.wrapType2 {
    inherit pname version src;

    extraInstallCommands = ''
      desktop=$(find ${appimageContents} -maxdepth 3 -name '*.desktop' | head -n1)
      install -m 444 -D "$desktop" $out/share/applications/nyxt.desktop
      sed -i "s|^Exec=.*|Exec=$out/bin/nyxt %U|" $out/share/applications/nyxt.desktop
    '';
  }
