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
          version = "0.1.0";

          inherit src nodejs;

          npmDepsHash = "sha256-YhRIq1dibRrUl+V12vzBuDFKAnl7lDLp26lGAUxazlw=";
          npmBuildScript = "build";

          installPhase = ''
            runHook preInstall

            mkdir -p $out/bin
            cp -r dist $out/
            ln -s $out/dist/index.js $out/bin/azul
            chmod +x $out/bin/azul

            runHook postInstall
          '';
        };
      }
    );
}

