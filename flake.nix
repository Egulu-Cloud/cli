{
  description = "Egulu Cloud command-line interface for Linux";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs = { nixpkgs, ... }:
    let
      targets = {
        x86_64-linux = {
          arch = "x64";
          hash = "sha256-Xg5BgCrcHZwU3HyLMkzyW4ace8LfExOUZuXH7S0YEkU=";
        };
        aarch64-linux = {
          arch = "arm64";
          hash = "sha256-J2WhAA3//GCnNBLL1j+geAbHhuquEddp9pbp9RDbBuc=";
        };
      };
    in {
      packages = builtins.mapAttrs (system: target:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          egulu = pkgs.stdenvNoCC.mkDerivation rec {
            pname = "egulu";
            version = "0.1.2";

            src = pkgs.fetchurl {
              url = "https://github.com/Egulu-Cloud/cli/releases/download/v${version}/egulu-linux-${target.arch}";
              inherit (target) hash;
            };

            dontUnpack = true;
            dontStrip = true;
            nativeBuildInputs = [ pkgs.autoPatchelfHook ];
            buildInputs = [ pkgs.stdenv.cc.cc.lib ];
            runtimeDependencies = map pkgs.lib.getLib [ pkgs.icu pkgs.openssl pkgs.zlib ];

            installPhase = ''
              runHook preInstall
              install -Dm755 "$src" "$out/bin/egulu"
              install -Dm644 ${./LICENSE} "$out/share/licenses/egulu/LICENSE"
              install -Dm644 ${./logo.png} "$out/share/pixmaps/egulu.png"
              runHook postInstall
            '';

            doInstallCheck = true;
            installCheckPhase = ''
              runHook preInstallCheck
              HOME="$TMPDIR" "$out/bin/egulu" --version
              runHook postInstallCheck
            '';

            meta = {
              description = "Manage Egulu Cloud resources from the command line";
              homepage = "https://egulu.cloud/";
              license = pkgs.lib.licenses.asl20;
              mainProgram = "egulu";
              platforms = builtins.attrNames targets;
            };
          };
        in {
          inherit egulu;
          default = egulu;
        }
      ) targets;
    };
}
