{
  pkgs,
  userSettings,
  ...
}: {
  environment.systemPackages = with pkgs; [
    kanata # keyboard
    unnaturalscrollwheels # mouse
  ];

  launchd = {
    # launchctl print system/org.nixos.<name>
    daemons = {
      ##### Keyboard #####
      # Kanata, a keyboard remapper
      # Ensure /run/current-system/sw/bin/kanata is whitelisted in Security & Privacy > Accessibility (need to redo after each update)
      # sudo launchctl kickstart -k system/org.nixos.kanata
      kanata = {
        command = "${pkgs.kanata}/bin/kanata --cfg '${userSettings.homeDir}/Library/Application Support/kanata/kanata.kbd'";
        serviceConfig = {
          KeepAlive = true;
          RunAtLoad = true;
          # StandardOutPath = "/tmp/kanata.log"; # For debugging if needed
          # StandardErrorPath = "/tmp/kanata.log";
        };
      };
      # Karabiner driver is needed by Kanata, instructions are adapted from:
      # https://github.com/jtroo/kanata/discussions/1537
      karabiner = {
        command = "'${pkgs.karabiner-elements.driver}/Library/Application Support/org.pqrs/Karabiner-DriverKit-VirtualHIDDevice/Applications/Karabiner-VirtualHIDDevice-Daemon.app/Contents/MacOS/Karabiner-VirtualHIDDevice-Daemon'";
        serviceConfig = {
          KeepAlive = true;
          RunAtLoad = true;
          # StandardOutPath = "/tmp/karabiner.log";
          # StandardErrorPath = "/tmp/karabiner.log";
        };
      };
    };

    agents = {
      ##### Mouse #####
      # UnnaturalScrollWheels doesn't start due to a bug: https://github.com/ther0n/UnnaturalScrollWheels/issues/51
      mouse = {
        command = "'/Applications/Nix Apps/UnnaturalScrollWheels.app/Contents/MacOS/UnnaturalScrollWheels'";
        serviceConfig = {
          KeepAlive = false; # So that we can stop it from bar
          RunAtLoad = true;
        };
      };
    };
  };

  # Kanata can boot-loop if permission is missing.
  # Check that kanata is running, warn if otherwise.
  system.activationScripts.postActivation.text =
    # bash
    ''
      kanata_pid() {
        launchctl print system/org.nixos.kanata | awk '$1 == "pid" {print $3}'
      }

      # Seconds since the process started, from ps etime ([[dd-]hh:]mm:ss)
      kanata_age() {
        ps -o etime= -p "$1" | awk '{
          t = $1; d = 0
          if (index(t, "-")) { split(t, a, "-"); d = a[1]; t = a[2] }
          n = split(t, p, ":"); s = 0
          for (i = 1; i <= n; i++) s = s * 60 + p[i]
          print d * 86400 + s
        }'
      }

      pid=$(kanata_pid)
      if [[ -n "$pid" ]]; then
        age=$(kanata_age "$pid")
        if (( age < 2 )); then
          sleep $((2 - age))
        fi
      fi

      if [[ -z "$pid" || "$(kanata_pid)" != "$pid" ]]; then
        echo "kanata: CRASH LOOP or not running (pid '$pid')" >&2
      fi
    '';
}
