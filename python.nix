{ packages ? import <nixpkgs> {} }:

packages.mkShell {
  # 基本シェルから buildInputs を継承
  buildInputs = with packages; [
    pip
    python314
  ];

  shellHook = ''
    echo "Node.js development environment activated"
    echo "Node.js version: $(node --version)"
    echo "pnpm version: $(pnpm --version)" 
  '';
}
