# Upstream publishes one self-contained NativeAOT binary per arch; it links
# only libc/libm, so autoPatchelfHook is the whole packaging story.
{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
  openssl,
  krb5,
  zlib,
}:
stdenv.mkDerivation rec {
  pname = "npgsqlrest";
  version = "4.2.0";

  src = fetchurl {
    url = "https://github.com/NpgsqlRest/NpgsqlRest/releases/download/v${version}/npgsqlrest-linux-arm64";
    hash = "sha256-Lr3ZAxTYTm07Si/YMqKunZ3C2GKeWWHE3BoZC6PCs9g=";
  };

  # NativeAOT links libc/libm statically and dlopens TLS and GSSAPI at run
  # time, so these never appear as NEEDED entries: they have to be on the
  # RPATH or the process aborts with "No usable version of libssl was found".
  nativeBuildInputs = [autoPatchelfHook];
  buildInputs = [stdenv.cc.cc.lib];
  # `.out` explicitly: openssl's first output is `bin`, whose `lib/` is empty,
  # so naming the package alone yields an RPATH that cannot resolve libssl.
  runtimeDependencies = [
    openssl.out
    krb5
    zlib
  ];
  dontUnpack = true;

  installPhase = ''
    install -Dm755 $src $out/bin/npgsqlrest
  '';

  meta = {
    description = "REST API for PostgreSQL tables and functions";
    homepage = "https://npgsqlrest.github.io";
    license = lib.licenses.mit;
    platforms = ["aarch64-linux"];
    mainProgram = "npgsqlrest";
  };
}
