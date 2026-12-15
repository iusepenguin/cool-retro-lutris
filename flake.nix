{
  description = "cool-retro-lutris development environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    { self, nixpkgs }:
    let
      supportedSystems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
      forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
    in
    {
      devShells = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default = pkgs.mkShell {
            name = "cool-retro-lutris-dev";

            LC_ALL = "C.UTF-8";

            nativeBuildInputs = with pkgs; [
              qt6.qmake
              qt6.wrapQtAppsHook
              gcc
              gnumake
              pkg-config
            ];

            buildInputs = with pkgs; [
              qt6.qtbase
              qt6.qtdeclarative
              qt6.qt5compat
              qt6.qtshadertools
              qt6.qtwayland
            ];

            shellHook = ''
              export QT_QUICK_CONTROLS_STYLE="Fusion"
              unset QT_STYLE_OVERRIDE QT_QPA_PLATFORMTHEME
            '';
          };
        }
      );
    };
}