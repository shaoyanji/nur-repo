{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
  zlib,
  openssl,
  gmp,
}: let
  inherit (stdenv.hostPlatform) system;
  bySystem = table: table.${system} or table.x86_64-linux;
in
  stdenv.mkDerivation rec {
    pname = "simplex-chat";
    version = "7.1.7";

    src = fetchurl (bySystem {
      x86_64-linux = {
        url = "https://github.com/simplex-chat/simplex-chat/releases/download/v${version}/simplex-chat-ubuntu-22_04-x86_64";
        hash = "sha256-VwSi3a6yQxxVTFMwH41sdA37gzKobuxLWeDUf5ef1ko=";
      };
      aarch64-linux = {
        url = "https://github.com/simplex-chat/simplex-chat/releases/download/v${version}/simplex-chat-ubuntu-22_04-aarch64";
        hash = "sha256-dhOD1P+vEfFmhiNKUGm6XpEmadw0W0OuMXVBRJPd+nQ=";
      };
    });

    dontUnpack = true;

    nativeBuildInputs = [autoPatchelfHook];
    buildInputs = [zlib openssl gmp stdenv.cc.cc.lib];

    installPhase = ''
      install -Dm755 $src $out/bin/simplex-chat
    '';

    meta = with lib; {
      description = "SimpleX Chat CLI and WebSocket daemon";
      homepage = "https://simplex.chat";
      license = licenses.agpl3Only;
      platforms = ["x86_64-linux" "aarch64-linux"];
      mainProgram = "simplex-chat";
    };
  }
