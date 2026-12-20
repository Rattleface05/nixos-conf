{ stdenvNoCC, fetchurl }:
let
  pname = "yet-another-monochrome-icon-set";
  version = "587bcba"; # v1.6.8

  src = fetchurl {
    url = "https://bitbucket.org/dirn-typo/yet-another-monochrome-icon-set/get/${version}.tar.gz";
    sha256 = "sha256-jFsLY7fBxCVmuF12jk1NclODAAJuzwMcGcRPm4Gv+bQ=";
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
