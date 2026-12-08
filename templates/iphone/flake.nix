# templates/iphone/flake.nix
# Qompass AI flake template - iPhone / iOS (aarch64-ios cross)
# Copyright (C) 2025 Qompass AI, All rights reserved
# -----------------------------------------------------
{
  description = "Example package for iOS (Qompass AI flake template)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = {
    self,
    nixpkgs,
    flake-utils,
  }:
    flake-utils.lib.eachSystem [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ] (
      system: let
        crossPkgs = import nixpkgs {
          localSystem = system;
          # The bare config, deliberately not lib.systems.examples.iphone64:
          # that example is stale (darwinSdkVersion 14.3, xcodeVer 12.3,
          # useiOSPrebuilt) and its SDK chain fails to evaluate in current
          # nixpkgs. See README.md, "Target notes".
          crossSystem = { config = "aarch64-apple-ios"; };
          # Parts of the iOS stdenv's dependency chain declare platforms
          # that do not cover iOS (allowUnsupportedSystem), and the chain
          # includes the unfree Xcode.app stub package (allowUnfree).
          # Both flags widen *evaluation* only; building still requires
          # the user to supply Xcode under Apple's licence. See README.md.
          config = {
            allowUnsupportedSystem = true;
            allowUnfree = true;
          };
        };
        inherit (crossPkgs) lib stdenv;

        # The example package. Replace it with your own; keep the meta
        # block and update its values for your package.
        hello-template = crossPkgs.stdenv.mkDerivation {
          pname = "hello-template";
          version = "0.1.0";

          src = ./src;

          buildPhase = ''
            runHook preBuild
            $CC -O2 -o hello${stdenv.hostPlatform.extensions.executable} hello.c
            runHook postBuild
          '';

          installPhase = ''
            runHook preInstall
            mkdir -p $out/bin
            cp hello${stdenv.hostPlatform.extensions.executable} $out/bin/
            runHook postInstall
          '';

          meta = with lib; {
            # available: auto-generated; do not set. See README.md#available
            # badPlatforms = [ "i686-linux" ]; # See README.md#badplatforms
            # branch = "1.0"; # See README.md#branch
            # Whether the package is known-broken. See README.md#broken
            broken = false;
            # Link(s) to the changelog. See README.md#changelog
            changelog = "https://github.com/qompassai/your-package/blob/main/CHANGELOG.md";
            # cmakeConfigModules = [ "HelloTemplate" ]; # See README.md#cmakeconfigmodules
            # One-line description of the package. See README.md#description
            description = "Example program for the iOS template";
            # donationPage = "https://example.org/donate"; # See README.md#donationpage
            # Page where the current release can be found. See README.md#downloadpage
            downloadPage = "https://github.com/qompassai/your-package/releases";
            # executables = [ "hello" ]; # See README.md#executables
            # The package's homepage. See README.md#homepage
            homepage = "https://github.com/qompassai/your-package";
            # hydraPlatforms = platforms; # See README.md#hydraplatforms
            # identifiers = { cpe = [ "cpe:2.3:a:vendor:product" ]; }; # See README.md#identifiers
            # insecure = false; # See README.md#insecure
            # isBuildPythonPackage = [ ]; # See README.md#isbuildpythonpackage
            # isFcitxEngine = false; # See README.md#isfcitxengine
            # isGutenprint = false; # See README.md#isgutenprint
            # isHydraChannel = false; # See README.md#ishydrachannel
            # isIbusEngine = false; # See README.md#isibusengine
            # knownVulnerabilities = [ "CVE-0000-0000" ]; # See README.md#knownvulnerabilities
            # License(s) of the package, from lib/licenses.nix. See README.md#license
            license = licenses.asl20;
            # Full description of the package. See README.md#longdescription
            longDescription = ''
              A minimal C program that prints a greeting. It is the example
              package for the iPhone / iOS (aarch64-ios cross) flake template.
              Replace it with your own package; keep the meta block
              and update its values.
            '';
            # mainDarwinApp = "HelloTemplate"; # See README.md#maindarwinapp
            # Main executable, for `nix run` / lib.getExe. See README.md#mainprogram
            mainProgram = "hello";
            # Maintainer attrsets (never strings). See README.md#maintainers
            maintainers = [
              {
                name = "Qompass AI";
                email = "maintainers@qompass.ai";
                github = "qompassai";
              }
            ];
            # maintainersPosition: auto-generated; do not set. See README.md#maintainersposition
            # maxSilent = 3600; # See README.md#maxsilent
            # name = "hello-template"; # See README.md#name
            # nonTeamMaintainers = [ ]; # See README.md#nonteammaintainers
            # outputsToInstall = [ "out" ]; # See README.md#outputstoinstall
            # pkgConfigModules = [ "hello-template" ]; # See README.md#pkgconfigmodules
            # Systems this package supports. See README.md#platforms
            platforms = [ "aarch64-ios" ];
            # position: auto-generated; do not set. See README.md#position
            # priority = 5; # See README.md#priority
            # problems = { }; # See README.md#problems
            # schedulingPriority = 100; # See README.md#schedulingpriority
            # Where the code comes from (lib.sourceTypes). See README.md#sourceprovenance
            sourceProvenance = [ sourceTypes.fromSource ];
            # tag = "template"; # See README.md#tag
            # teams = [ ]; # nixpkgs team attrsets (lib.teams) # See README.md#teams
            # teamsPosition: auto-generated; do not set. See README.md#teamsposition
            # timeout = 3600; # See README.md#timeout
            # unfree = false; # See README.md#unfree
            # unsupported = false; # See README.md#unsupported
            # version = "0.1.0"; # See README.md#version
          };
        };
      in {
        packages.default = hello-template;
      }
    );
}
