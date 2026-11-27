{
  description = "for quint dev";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};

        devPackages = with pkgs; [
          # utility
          git
          gnupg

          quint

          # js runtime
          nodejs

          # shell
          bash
          zsh
        ];
      in
        {
          devShells.default = with pkgs; mkShell {
            packages = devPackages;
            shellHook = ''
                export PATH=$HOME/.npm_global/bin:$PATH
                export NPM_CONFIG_PREFIX="~/.npm_global"
            '';
          };
        });
}
