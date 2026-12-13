{
  description = "eliezer-weekly-roundup: Hermetic shac & shac-mcp verification toolchain";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/2786a2a72088ecf32aea5b3ec52099e6a7cff78f";
    shac-src = {
      url = "github:shac-project/shac/264e52d393bf477dc1fba200a532efc34887e20f";
      flake = false;
    };
    shac-mcp-src = {
      url = "github:InnodataAgenticResearch/shac-mcp/821834a06d1654d42df21b23d2d7d3d3d19133c3";
      flake = false;
    };
  };

  outputs =
    {
      nixpkgs,
      shac-src,
      shac-mcp-src,
      ...
    }:
    let
      inherit (nixpkgs) lib;
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
        "x86_64-darwin"
      ];
      forAllSystems = f: lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});

      shacFor = pkgs: pkgs.callPackage ./nix/shac.nix { src = shac-src; };

      shacMcpFor =
        pkgs:
        pkgs.callPackage "${shac-mcp-src}/nix/shac-mcp.nix" {
          shac = shacFor pkgs;
          toolPackages = [
            pkgs.git
            pkgs.ruff
          ];
        };

      policySource = lib.fileset.toSource {
        root = ./.;
        fileset = lib.fileset.unions [
          ./AGENTS.md
          ./checks
          ./pyproject.toml
          ./shac.star
          ./shac.textproto
          ./src
          ./tests
        ];
      };

      devTools =
        pkgs: with pkgs; [
          (shacFor pkgs)
          (shacMcpFor pkgs)
          ruff
          nixfmt
          git
          python3
        ];
    in
    {
      packages = forAllSystems (pkgs: {
        default = shacMcpFor pkgs;
        shac = shacFor pkgs;
        shac-mcp = shacMcpFor pkgs;
      });

      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          packages = devTools pkgs;
        };
      });

      formatter = forAllSystems (pkgs: pkgs.nixfmt);

      checks = forAllSystems (pkgs: {
        shac =
          pkgs.runCommand "eliezer-weekly-roundup-shac"
            {
              nativeBuildInputs = devTools pkgs;
            }
            ''
              cp -r ${policySource} src
              chmod -R u+w src
              cd src
              export HOME="$TMPDIR/home" LANG=C.UTF-8 TZ=UTC
              mkdir -p "$HOME"
              git init -q
              git config user.email "ci@example.com"
              git config user.name "CI"
              git add -A
              git commit -q -m "ci"
              shac test
              shac check --all --var=check_ruff=true
              printf '%s\n%s\n' \
                '{"jsonrpc":"2.0","id":1,"method":"initialize"}' \
                '{"jsonrpc":"2.0","id":2,"method":"tools/call","params":{"name":"shac_sync_docs","arguments":{"agents_file":"AGENTS.md","check_only":true}}}' \
                | shac-mcp | python3 -c '
              import json, sys
              msgs = [json.loads(l) for l in sys.stdin if l.strip()]
              res = msgs[-1]["result"]
              payload = json.loads(res["content"][0]["text"])
              assert not res.get("isError") and payload.get("ok"), payload
              '
              touch $out
            '';
      });
    };
}
