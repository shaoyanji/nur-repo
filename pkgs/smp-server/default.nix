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
    pname = "smp-server";
    version = "6.5.0";

    src = fetchurl (bySystem {
      x86_64-linux = {
        url = "https://github.com/simplex-chat/simplexmq/releases/download/v${version}/smp-server-ubuntu-22_04-x86-64";
        hash = "sha256-8eVT2Kt6aHxE/62Sf9Z3QyLsAYby9gtPV+UniMksJGs=";
      };
      aarch64-linux = {
        url = "https://github.com/simplex-chat/simplexmq/releases/download/v${version}/smp-server-ubuntu-22_04-aarch64";
        hash = "sha256-Idr3WbDX96NyuC7SM1miZj6B+dQoixqPv68VOgduIOs=";
      };
    });

    dontUnpack = true;

    nativeBuildInputs = [autoPatchelfHook];
    buildInputs = [zlib openssl gmp stdenv.cc.cc.lib];

    installPhase = ''
      install -Dm755 $src $out/bin/smp-server
    '';

    meta = with lib; {
      description = "SimpleX Messaging Protocol (SMP) server broker";
      homepage = "https://simplex.chat";
      license = licenses.agpl3Only;
      platforms = ["x86_64-linux" "aarch64-linux"];
      mainProgram = "smp-server";
    };
  }
