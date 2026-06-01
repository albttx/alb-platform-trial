{
  description = "Development shell — pinned via Nix flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShells.default = pkgs.mkShell {
          name = "dev";

          packages = with pkgs; [
            # Core utilities
            git
            curl
            jq
            gnumake

            # Language runtimes
            nodejs_22

            # Linting / formatting
            # prettier
          ];

          shellHook = ''
            echo "dev shell ready ($(uname -m))"
          '';
        };
      }
    );
}
