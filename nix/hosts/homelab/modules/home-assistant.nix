{
  pkgs,
  ...
}: {
  services.home-assistant = {
    enable = true;

    extraComponents = [
      "zha"
      "mqtt"
      "samsungtv"
      "broadlink"
      "kegtron"
    ];
    extraPackages = ps:
      with ps; [
        getmac
        pyatv
        samsungctl
        samsungtvws
      ];
    customComponents = with pkgs;[
      home-assistant-custom-components.samsungtv-smart
    ];

    # Your configuration.yaml as a Nix attribute set.
    config = {
      default_config = {};
      homeassistant = {
        internal_url = "http://homelab.local:8123";
        external_url = "https://home.heyzec.dedyn.io";
      };

      # These features have their configs stored as YAML in /var/lib/hass/
      # They are also to be modified by HA itself (file as state)
      automation = "!include automations.yaml";
      script = "!include scripts.yaml";
      template = "!include templates.yaml";
    };
  };

  services.mosquitto = {
    enable = true;
    listeners = [
      {
        acl = ["pattern readwrite #"];
        omitPasswordAuth = true;
        settings.allow_anonymous = true;
      }
    ];
  };

  services.zigbee2mqtt = {
    enable = true;
    settings = {
      frontend = true;
      serial = {
        adapter = "ember";
      };
    };
  };

  # 8080 is for Zigbee2MQTT frontend
  networking.firewall.allowedTCPPorts = [1883 8123 8080];
  services.caddy.virtualHosts."home.heyzec.dedyn.io".extraConfig = ''
    reverse_proxy * localhost:8123
  '';
}
