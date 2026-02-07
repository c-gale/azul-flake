{
  description = "Azul CLI tool";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };

        nodejs = pkgs.nodejs_20;

        src = pkgs.fetchFromGitHub {
          owner = "ransomwave";
          repo = "azul";
          rev = "f5d3c66c8ee59ff71e6486aa13238dedb6449b78"; # tag, branch, or commit
          sha256 = "sha256-2OZ4aMFFvTjzPenHOMUqIU5SNrY4gdinbMBiFXAHdv8=";
        };
      in
      {
        packages.default = pkgs.buildNpmPackage {
          pname = "azul";
          version = "1.2.3a";

          src = pkgs.fetchFromGitHub {
            owner = "ransomwave";
            repo = "azul";
            rev = "f5d3c66c8ee59ff71e6486aa13238dedb6449b78"; # tag, branch, or commit
            sha256 = "sha256-2OZ4aMFFvTjzPenHOMUqIU5SNrY4gdinbMBiFXAHdv8=";
          }; # fetched repo or ./. if local

          nodejs = pkgs.nodejs_20;

          # First build will fail and print the correct hash
          npmDepsHash = "sha256-YhRIq1dibRrUl+V12vzBuDFKAnl7lDLp26lGAUxazlw=";

          npmBuildScript = "build";

          # DO NOT override installPhase
          # npm will:
          # - run tsc
          # - install dist/*
          # - generate $out/bin/azul → dist/cli.js
        };
      }
    );
}
