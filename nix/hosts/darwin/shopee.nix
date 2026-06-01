{pkgs, ...}: {
  launchd = {
    # launchctl print gui/$(id -u)/org.nixos.<name>
    agents = {
      spex-socket = {
        command = "${pkgs.socat}/bin/socat -d -d -d UNIX-LISTEN:/tmp/spex.sock,reuseaddr,fork TCP:agent-tcp.spex.test.shopee.io:9299";

        serviceConfig = {
          KeepAlive = true;
          RunAtLoad = true;
          StandardOutPath = "/tmp/spex.log";
          StandardErrorPath = "/tmp/spex.log";
        };
      };
      release-verify-proxy = let
        folder = "/Users/SIPSS0377/hacks/release-verify-proxy";
      in {
        command = "/usr/bin/python3 ${folder}/main.py";

        serviceConfig = {
          WorkingDirectory = folder;
          KeepAlive = true;
          RunAtLoad = true;
          # StandardOutPath = "/tmp/release-verify-proxy.log";
          # StandardErrorPath = "/tmp/release-verify-proxy.log";
        };
      };
      softly = let
        folder = "/Users/SIPSS0377/hacks/softly";
      in {
        command = "./result/bin/softly --gas.config plus.yml";

        serviceConfig = {
          WorkingDirectory = folder;
          KeepAlive = true;
          RunAtLoad = true;
          StandardOutPath = "/tmp/softly.log";
          StandardErrorPath = "/tmp/softly.log";
        };
      };
    };
  };
}
