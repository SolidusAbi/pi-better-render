{
  description = "Better-Render extension for the Pi coding agent";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      packages = forAllSystems (
        system:
        let
          pkgs = import nixpkgs { inherit system; };
        in
        {
          default = pkgs.buildNpmPackage (finalAttrs: {
            pname = "pi-better-render";
            version = "0.6.0";

            src = pkgs.lib.cleanSource ./.;

            dontNpmBuild = true;

            npmDepsHash = "sha256-LzxUoHlG+MlL8x7iJfVvc7orK1PChEtunZDx5qdSuHk=";

            npmFlags = [ "--omit=dev,peer" ];

            installPhase = ''
              runHook preInstall

              mkdir -p $out
              cp -r . $out/

              runHook postInstall
            '';
          });
        }
      );
    };
}
