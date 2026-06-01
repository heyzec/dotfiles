{pkgs, ...}: {
  nixpkgs.config.allowUnfree = true;
  environment.systemPackages = with pkgs; [
    # General
    alacritty
    kitty
    nh
    git-crypt
    terminal-notifier # alternative to notify-send
    choose-gui # current alternative to rofi
    # macshot # better alternative to flameshot, but not available on nixpkgs
    ctpv
    brave
    ijq
    entr
    custom.clippers

    claude-code
    custom.happy-coder
    localsend
    ice-bar

    # General Dev Tools
    vscode
    # code-cursor # use homebrew instead, cursor updates too frequently and will complain for updates
    dbeaver-bin
    bruno

    # Dev Tools specific to Shopee
    socat
    mycli
    gitlab-ci-local

    # Shopee Internal Tools
    shopee.smc
    shopee.spkit-cli
    shopee.spcli
    shopee.skynet-cli
    shopee.skynet-gen
    shopee.skynet-base
  ];
}
