{ inputs, ... }:
let
  utils = import ../hostUtils.nix { inherit inputs; };
  system = "aarch64-darwin";
in
utils.homeManagerSetup {
  inherit system;
  username = "simon";
  config = { pkgs, pkgs-unstable, ... }: {
    home.packages = [
      # the release flake needs AWS-LC available to its Rust build
      (inputs.swarm.packages.${system}.default.overrideAttrs (old: {
        nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ pkgs-unstable.pkg-config ];
        buildInputs = (old.buildInputs or [ ]) ++ [ pkgs-unstable.aws-lc ];
      }))
      pkgs.openssl
    ];
    entertainment.enable = true;
    personal.enable = true;
    language = {
      python.enable = true;
    };
    nvim.showBattery = true;
  };
  extraHomeModules = [
    ./home.nix
  ];
}
