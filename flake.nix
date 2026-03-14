{
  description = "Standalone flake for the oo7 PAM module";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    oo7Src = {
      url = "github:codegod100/oo7/30e0035";
      flake = false;
    };
  };

  outputs = { self, nixpkgs, flake-utils, oo7Src }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
      in
      {
        packages.default = pkgs.rustPlatform.buildRustPackage {
          pname = "oo7-pam";
          version = "0.6.0";

          src = oo7Src;

          cargoHash = "sha256-4mZ33LOvoifsh7MXuRZuRHjqUAuY5ChRDZPQ95IHLv0=";
          cargoBuildFlags = [ "-p" "oo7-pam" ];
          cargoTestFlags = [ "-p" "oo7-pam" ];

          installPhase = ''
            runHook preInstall
            mkdir -p $out/lib/security
            cp target/${pkgs.stdenv.hostPlatform.rust.cargoShortTarget}/release/libpam_oo7.so \
              $out/lib/security/pam_oo7.so
            runHook postInstall
          '';

          meta = with pkgs.lib; {
            description = "PAM module for oo7 Secret Service integration";
            homepage = "https://github.com/linux-credentials/oo7";
            license = licenses.mit;
            platforms = platforms.linux;
          };
        };
      });
}
