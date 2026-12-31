{
  lib,
  stdenv,
  fetchurl,
}:
stdenv.mkDerivation rec {
  pname = "iventoy";
  version = "1.0.52";

  # The upstream updater ships iventoy.dat and the driver ISO with the
  # executable. Refresh them together while retaining local configuration.
  src = fetchurl {
    url = "https://github.com/ventoy/PXE/releases/download/v${version}/iventoy-${version}-linux-x86_64-free.tar.gz";
    hash = "sha256-hxwyxRx72IXNQ7c/NkmoeNFD2Tdm9efeuy8jfDYJwDs=";
  };

  sourceRoot = "iventoy";
  dontBuild = true;
  dontConfigure = true;
  # stdenv's fixup (strip/patch-shebangs) would alter the binary and trip
  # iVentoy's self-checksum ("checksum not match"). Keep every byte intact.
  dontStrip = true;
  dontFixup = true;
  dontPatchShebangs = true;
  # NOTE: do NOT patchelf the binary: iVentoy self-checksums lib/iventoy
  # and refuses to start ("checksum not match") on any modification.
  # Instead the service bind-mounts a working glibc loader over /lib64
  # and uses LD_LIBRARY_PATH for the bundled lib/lin64 dependencies.

  installPhase = ''
    runHook preInstall
    mkdir -p $out/share/iventoy
    cp -r ./* $out/share/iventoy/
    runHook postInstall
  '';

  meta = with lib; {
    description = "iVentoy network PXE boot server (free edition)";
    sourceProvenance = with sourceTypes; [binaryNativeCode];
    license = licenses.unfree;
    platforms = ["x86_64-linux"];
    mainProgram = "iventoy";
  };
}
