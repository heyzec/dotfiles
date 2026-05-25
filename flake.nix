{
  description = "Flake of heyzec";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixos-hardware.url = "github:NixOS/nixos-hardware/master";
    # private.url = "github:heyzec/dotfiles-private"; # use "git+file:///path/to/private" for local testing

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-darwin = {
      url = "github:LnL7/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    shopeepkgs = {
      url = "path:/Users/SIPSS0377/hacks/shopeepkgs";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-colors.url = "github:misterio77/nix-colors";
    wayland-displays = {
      url = "github:heyzec/wayland-displays/next";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {self, ...} @ inputs: let
    utils = (import nix/utils.nix) {inherit self inputs;};
    inherit (utils) mkNixosSystem mkNixosSystemWithHm mkHmConfig mkDarwinSystem forSystems;
  in {
    nixosConfigurations = {
      # The standard configuration (home manager standalone)
      "devpad" = mkNixosSystem "devpad" {modules = [./nix/hosts/devpad];};
      # The configuration for build-vm (home manager as a module)
      "devpad-vm" = mkNixosSystemWithHm "devpad-vm" "heyzec" {
        username = "heyzec";
        modulesNixos = [./nix/hosts/devpad];
        modulesHm = [./nix/home];
      };
      "homelab" = mkNixosSystem "homelab" {modules = [./nix/hosts/homelab];};
    };

    homeConfigurations =
      {
        "heyzec" = mkHmConfig "heyzec" {modules = [./nix/home];};
      }
      // (
        let
          evaled = builtins.tryEval (import ./nix/settings.crypt.nix);
        in
          if evaled.success
          then {
            "${evaled.value.darwin.username}" = mkHmConfig "darwin" {modules = [./nix/home];};
          }
          else {}
      );

    darwinConfigurations = {
      "darwin" = mkDarwinSystem "darwin" {modules = [./nix/hosts/darwin];};
    };

    devShells = let
      systems = ["x86_64-linux" "aarch64-darwin"];
    in
      forSystems systems (pkgs: {
        nix = pkgs.callPackage nix/shell.nix {};
        surfingkeys = pkgs.callPackage browsers/surfingkeys/shell.nix {};
      });
  };
}
