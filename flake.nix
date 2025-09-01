{
  description = "A development environment for Rust and Python with Maturin";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        python = pkgs.python3;
      in
      {
        devShells.default = pkgs.mkShell {
          buildInputs = [
            # Rust toolchain (compiler, cargo, rust-analyzer, etc.)
            pkgs.rust-analyzer

            # The maturin tool for Rust/Python interop
            pkgs.maturin

            # Python is needed for maturin
            python

            # Common dependencies for building Rust projects
            pkgs.pkg-config
            pkgs.openssl
          ];

          shellHook = ''
            echo "✅ Rust, Python, and Maturin environment loaded."
          '';
        };
      });
}
