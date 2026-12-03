{
  description = "Nix development environment for embedded simulator";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs  }: 
  let
    system = "x86_64-linux";
    pkgs = import nixpkgs { inherit system; };
  in
  {
    devShells.${system}.default = pkgs.mkShell {
      buildInputs = with pkgs; [
        git
        pnpm
        nodejs
        arduino-cli
      ];

      shellHook = ''
        arduino-cli core install arduino:avr
        alias test="pnpm test"
        alias dev="pnpm dev"
        echo "Entered development shell for embedded simulator"
      '';

    };
  };
}
