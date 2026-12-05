{ lib, ... }: {
  perSystem =
    { pkgs, ... }:
    let
      zig = pkgs.zig_0_17;
      inherit (zig) stdenv;
    in
    {
      packages.rhine = stdenv.mkDerivation (finalAttrs: {
        pname = "rhine";
        version = "0.5.0";

        src = pkgs.fetchFromCodeberg {
          owner = "Sivecano";
          repo = "rhine";
          tag = finalAttrs.version;
          hash = "sha256-BwNMQe6aVUmTyRzkAnwubgYmyXZksxJOjDrfew9xZXI=";
        };

        zigBuildFlags = "--system ${finalAttrs.deps}";

        nativeBuildInputs = with pkgs; [
          libxkbcommon
          pkg-config
          river
          wayland-protocols
          wayland-scanner
          zig
        ];

        buildInputs = [
          pkgs.wayland
        ];

        depsHash = "sha256-GFxAxBWUtxK/jpewv2BlsASevtGfRyyVYqlXSD1CIiQ=";
        deps =
          pkgs.runCommand "${finalAttrs.pname}-${finalAttrs.version}-deps"
            {
              inherit (finalAttrs) src;
              nativeBuildInputs = [ zig ];
              outputHash = finalAttrs.depsHash;
              outputHashMode = "recursive";
            }
            ''
              export ZIG_GLOBAL_CACHE_DIR="$PWD/.zig-cache"
              cp -r "$src"/. .

              zig build --fetch=all
              mkdir -p zig-pkg
              cp -r zig-pkg "$out"
            '';
      });
    };
}
