{
  description = "Expect testing framework";

  inputs = {
    flake-utils.url = "github:numtide/flake-utils";
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };

  outputs = {
    nixpkgs,
    flake-utils,
    ...
  }:
    flake-utils.lib.eachDefaultSystem (system: let
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
      dotnet-sdk = pkgs.dotnetCorePackages.sdk_9_0;
    in {
      devShell = pkgs.mkShell {
        buildInputs = [dotnet-sdk];
      };
    });
}
