{
  pkgs,
  userSettings,
  systemSettings,
  ...
}: let
  system = systemSettings.system;
  username = userSettings.username;
in {
  nixpkgs.hostPlatform = system;
  nix.settings.extra-platforms = ["x86_64-darwin" "aarch64-darwin"];

  # Necessary for using flakes on this system.
  nix.settings.experimental-features = "nix-command flakes";

  # Create /etc/zshrc that loads the nix-darwin environment.
  programs.zsh.enable = true;
  users.users."${username}".shell = pkgs.zsh;

  environment.variables = {
    NH_DARWIN_FLAKE = userSettings.flakeDir;
    NH_HOME_FLAKE = userSettings.flakeDir;
  };

  # End users can customise extraActivation, preActivation and postActivation
  system.activationScripts.extraActivation.text =
    # bash
    ''
      # Following line should allow us to avoid a logout/login cycle
      # https://medium.com/@zmre/nix-darwin-quick-tip-activate-your-preferences-f69942a93236
      /System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u
    '';

  system.primaryUser = username;
  system.stateVersion = 6;
}
