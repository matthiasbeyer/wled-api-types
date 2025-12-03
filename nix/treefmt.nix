{ pkgs, ... }:

{
  projectRootFile = "flake.nix";

  settings.excludes = [
    ".gitignore"
    ".gitlint"
  ];

  settings.formatter = pkgs.lib.optionalAttrs (pkgs ? rust-bin) {
    rustfmt.options = [
      "--config-path"
      "${../rustfmt.toml}"
    ];
  };

  programs = {
    rustfmt = pkgs.lib.optionalAttrs (pkgs ? rust-bin) {
      enable = true;
      package = pkgs.rust-bin.nightly.latest.rustfmt;
    };

    nixfmt.enable = true;
  };
}
