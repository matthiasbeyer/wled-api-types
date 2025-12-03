{
  description = "Rust library for talking to the WLED API";
  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    crane.url = "github:ipetkov/crane";
    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      crane,
      flake-utils,
      rust-overlay,
      ...
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs {
          inherit system;
          overlays = [ (import rust-overlay) ];
        };

        rustTarget = pkgs.rust-bin.fromRustupToolchainFile ./rust-toolchain.toml;

        unstableRustTarget = pkgs.rust-bin.selectLatestNightlyWith (
          toolchain:
          toolchain.default.override {
            extensions = [
              "rust-src"
              "miri"
              "rustfmt"
            ];
          }
        );

        craneLib = (crane.mkLib pkgs).overrideToolchain rustTarget;

        unstableCraneLib = (crane.mkLib pkgs).overrideToolchain unstableRustTarget;

        tomlInfo = craneLib.crateNameFromCargoToml { cargoToml = ./Cargo.toml; };

        src =
          let
            markdownFilter = path: _type: pkgs.lib.hasSuffix ".md" path;
            filterPath =
              path: type:
              builtins.any (f: f path type) [
                markdownFilter
                craneLib.filterCargoSources
                pkgs.lib.cleanSourceFilter
              ];
          in
          pkgs.lib.cleanSourceWith {
            src = ./.;
            filter = filterPath;
          };

        rustSrc = pkgs.lib.fileset.toSource {
          root = ./.;
          fileset =
            let
              includeFilesWithExt = ext: (pkgs.lib.fileset.fileFilter (file: file.hasExt ext) ./.);
            in
            pkgs.lib.fileset.unions (
              [
                ./Cargo.lock
                ./README.md
              ]
              ++ (builtins.map includeFilesWithExt [
                "rs"
                "toml"
              ])
            );
        };

        rustfmt' = pkgs.writeShellScriptBin "rustfmt" ''
          exec "${unstableRustTarget}/bin/rustfmt" "$@"
        '';

        formatting =
          let
            treefmtEval = inputs.treefmt-nix.lib.evalModule pkgs ./nix/treefmt.nix;
          in
          {
            formatter = treefmtEval.config.build.wrapper;
            check = treefmtEval.config.build.check src;
          };

        buildInputs = [ ];
        nativeBuildInputs = [ ];

        cargoArtifacts = craneLib.buildDepsOnly {
          src = rustSrc;
          cargoExtraArgs = "--all-features --all";
          inherit buildInputs;
          inherit nativeBuildInputs;
        };

        wledtypes = craneLib.buildPackage {
          inherit cargoArtifacts;
          src = rustSrc;
          version = tomlInfo.version;
          cargoExtraArgs = "--all-features --all";
          inherit buildInputs;
          inherit nativeBuildInputs;
        };

      in
      rec {
        inherit (formatting) formatter;

        checks = {
          inherit wledtypes;

          wledtypes-clippy = craneLib.cargoClippy {
            inherit cargoArtifacts;
            src = rustSrc;
            cargoExtraArgs = "--all --all-features";
            cargoClippyExtraArgs = "-- --deny warnings";
            inherit buildInputs;
            inherit nativeBuildInputs;
          };

          wledtypes-fmt = unstableCraneLib.cargoFmt {
            src = rustSrc;
          };
        };

        packages = {
          inherit wledtypes;
          default = packages.wledtypes;
        };

        devShells.default = pkgs.mkShell {
          inherit buildInputs;
          nativeBuildInputs = nativeBuildInputs ++ [
            rustfmt'
            rustTarget
            pkgs.cargo-insta

            pkgs.gitlint
          ];
        };
      }
    );
}
