{ stdenvNoCC, fetchurl }:
let
  pname = "yet-another-monochrome-icon-set";
  version = "1e3a25d"; # v1.6.5

  src = fetchurl {
    url = "https://bitbucket.org/dirn-typo/yet-another-monochrome-icon-set/get/${version}.tar.gz";
    sha256 = "sha256-/nUyUI+l5betHqBz+DrlKWjVsltMZWlVYVQO0jK3uPA=";
  };
in
stdenvNoCC.mkDerivation {
  inherit pname version src;
  sourceRoot = ".";

  installPhase = ''
    runHook preInstall

    mkdir -p $out/share/icons/YAMIS

    cp -r dirn-typo-yet-another-monochrome-icon-set-*/* $out/share/icons/YAMIS/

    runHook postInstall
  '';

  meta = {
    description = "A monochrome adaptive icon theme for KDE Plasma and desktop environments";
    homepage = "https://bitbucket.org/dirn-typo/yet-another-monochrome-icon-set";
    platforms = [
      "any"
      "x86_64-linux"
    ];
  };
}
