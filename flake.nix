# ==================================================================================================
# hakula.xyz-kiln Site Development Flake
# ==================================================================================================

{
  description = "hakula.xyz site development environment";

  # ------------------------------------------------------------------------------------------------
  # Inputs
  # ------------------------------------------------------------------------------------------------
  inputs = {
    # Following kiln's nixpkgs keeps the kiln package identical to its binary cache build.
    nixpkgs.follows = "kiln/nixpkgs";

    kiln.url = "github:hakulab/kiln/v1.1.0";

    devkit = {
      url = "github:hakulab/devkit/v9";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  # ------------------------------------------------------------------------------------------------
  # Outputs
  # ------------------------------------------------------------------------------------------------
  outputs =
    {
      nixpkgs,
      kiln,
      devkit,
      ...
    }:
    devkit.lib.eachSystem (builtins.attrNames kiln.packages) (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        dk = devkit.lib.mkLib pkgs;

        # ------------------------------------------------------------------------------------------
        # Pre-commit Hooks
        # ------------------------------------------------------------------------------------------
        preCommit = dk.preCommit {
          src = ./.;
          hooks = {
            cspell.package = dk.nodeTool "cspell";
            eslint.enable = true;
            markdownlint-cli2.settings.configPath = ".markdownlint-cli2.jsonc";
            nu-check.enable = true;
            prettier = {
              enable = true;
              package = dk.nodeTool "prettier";
            };
            ruff.enable = true;
            ruff-format.enable = true;
            shellcheck.enable = true;
            shfmt.enable = true;
            taplo.enable = true;
          };
        };
      in
      {
        # ------------------------------------------------------------------------------------------
        # Dev Shells
        # ------------------------------------------------------------------------------------------
        devShells = {
          default =
            let
              titleFonts = pkgs.google-fonts.override {
                fonts = [ "Shippori Mincho" ];
              };
            in
            pkgs.mkShell {
              name = "hakula.xyz-kiln-dev";

              inputsFrom = [ preCommit ];

              packages = [
                kiln.packages.${system}.kiln
                dk.nushell
              ]
              ++ builtins.attrValues dk.nodeToolchain
              ++ (with pkgs; [
                fontconfig
                (python314.withPackages (ps: [ ps.pillow ]))
              ]);

              FONTCONFIG_FILE = pkgs.makeFontsConf {
                fontDirectories = [
                  "${pkgs.sarasa-gothic}/share/fonts"
                  "${titleFonts}/share/fonts"
                ];
              };
            };

          workers = pkgs.mkShell {
            name = "hakula.xyz-kiln-workers";
            packages = builtins.attrValues dk.nodeToolchain;
          };
        };

        # ------------------------------------------------------------------------------------------
        # Formatter
        # ------------------------------------------------------------------------------------------
        formatter = pkgs.nixfmt-tree;
      }
    );
}
