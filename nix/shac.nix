{
  lib,
  stdenv,
  buildGoModule,
  patchelf,
  makeWrapper,
  src,
}:
let
  nsjail = if stdenv.hostPlatform.isAarch64 then "nsjail-linux-arm64" else "nsjail-linux-amd64";
in
buildGoModule {
  pname = "shac";
  version = "0.1.70";
  inherit src;
  vendorHash = null;

  patches = [ ./patches/shac-apparmor-userns-fallback.patch ];
  subPackages = [ "." ];
  nativeBuildInputs = [
    makeWrapper
  ]
  ++ lib.optionals stdenv.hostPlatform.isLinux [
    patchelf
  ];

  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
    patchelf \
      --set-interpreter "$(cat ${stdenv.cc}/nix-support/dynamic-linker)" \
      --set-rpath ${
        lib.makeLibraryPath [
          stdenv.cc.cc.lib
          stdenv.cc.libc
        ]
      } \
      internal/sandbox/${nsjail}
  '';

  postInstall = ''
    wrapProgram $out/bin/shac --set-default NIX_STORE /nix/store
  '';

  doCheck = false;

  meta = {
    description = "Scalable Hermetic Analysis and Checks: Starlark-defined checks";
    homepage = "https://github.com/shac-project/shac";
    license = lib.licenses.asl20;
    mainProgram = "shac";
  };
}
