{
  heyzec.power = {
    enable = true;

    blankAfter = 10 * 60; # 10 minutes
    sleepAfter = 15 * 60; # 15 minutes
    hibernateAfter = 1 * 60 * 60; # 1 hour

    commandBlankScreen = ''hyprctl dispatch "hl.dsp.dpms({ action = 'off' }))"'';
    commandUnblankScreen = ''hyprctl dispatch "hl.dsp.dpms({ action = 'on' }))"'';
    commandLockScreen = "hyprlock";
  };
}
