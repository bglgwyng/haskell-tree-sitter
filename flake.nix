{
  description = "Semantic language generation framework";

  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    haskell-flake.url = "github:srid/haskell-flake";
  };

  outputs = inputs @ { flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      debug = true;
      systems = [ "x86_64-linux" "aarch64-linux" "aarch64-darwin" "x86_64-darwin" ];

      imports = [
        inputs.haskell-flake.flakeModule
      ];

      perSystem = { config, self', inputs', pkgs, system, ... }: {
        haskellProjects.default = {
          projectRoot = ./.;
          settings = {
            tree-sitter.jailbreak = true;
            # tree-sitter.check = false;
            tree-sitter.extraBuildDepends = [ pkgs.tree-sitter ];
          };
          devShell = {
            hlsCheck.enable = false;
            tools = hpkgs: with hpkgs; {
              inherit cabal-fmt;
            };
            hoogle = true;
          };
        };
      };
    };
}
