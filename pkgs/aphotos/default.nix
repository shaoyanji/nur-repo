{
  lib,
  stdenvNoCC,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:
stdenvNoCC.mkDerivation {
  pname = "aphotos";
  version = "0.1.5";

  src = fetchurl {
    url = "https://github.com/thedavidweng/amazon-photos/releases/download/v0.1.5/aphotos_0.1.5_linux_amd64.tar.gz";
    hash = "sha256-FTRopEYItKeBI3U6+WX3BlC1S3n8dupxF0PkB2W7wrY=";
  };

  nativeBuildInputs = [autoPatchelfHook];
  buildInputs = [stdenv.cc.cc.lib];

  unpackPhase = "tar -xzf $src";
  installPhase = ''
    install -Dm755 aphotos $out/bin/aphotos
  '';

  meta = {
    description = "Unofficial Amazon Photos CLI and SDK";
    homepage = "https://github.com/thedavidweng/amazon-photos";
    license = lib.licenses.mit;
    mainProgram = "aphotos";
    platforms = ["x86_64-linux"];
    sourceProvenance = [lib.sourceTypes.binaryNativeCode];
  };
}
