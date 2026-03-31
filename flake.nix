{
  description = "a.llynx (/ə lɪŋks/), a local multi-provider cli/api proxy.";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
  };

  outputs = { self, nixpkgs }: let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
    package = pkgs.callPackage ./default.nix { };
  in {
    formatter.${system} = pkgs.nixfmt-rfc-style;

    packages.${system} = {
      default = package;
      allynx = package;
    };
  };
}
