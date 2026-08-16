{
  services = {
    earlyoom.enable = true;

    cron.enable = true;

    avahi = {
      enable = true;
      nssmdns4 = true;
      settings.publish = {
        "disable-publishing" = false;
        "publish-addresses" = true;
        "publish-workstation" = true;
        "disable-user-service-publishing" = false;
      };
    };
    pipewire = {
      enable = true;
      alsa.enable = true;
      pulse.enable = true;
    };
  };
}
