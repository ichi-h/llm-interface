{
  description = "llm-interface";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }: 
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};

        configJsonText = ''
          {
            "mcpServers": {
              "claude-code": {
                "command": "claude",
                "args": [
                  "mcp",
                  "serve"
                ]
              }
            }
          }
        '';

        config_json = pkgs.writeText "config.json" configJsonText;
      in
      {
        packages = {
          run = pkgs.writeShellApplication {
            name = "run_flake";
            runtimeInputs = [ pkgs.uv pkgs.python313 ];
            text = ''
              uv tool run mcpo --port 8981 --config ${config_json}
            '';
          };

          config_json = config_json;
        };
      }
    );
}
