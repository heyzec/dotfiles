# Adds the tmux-prefix mod to herdr-desktop without rebuilding it.
# Herdr loads mods from ~/.config/herdr-app/mods and never touches folders it does
# not ship, so the launcher links the mod in before starting the cached binary.
final: prev: let
  name = "herdr-desktop";
  layoutExamples = prev.fetchFromGitHub {
    owner = "herdrdev";
    repo = "herdr-layout-examples";
    rev = "909329fd3c5804bdabc086af85784a951560597c";
    hash = "sha256-whmhvs3Ouon6lu4p707rAq1O0nkXRZ2ztJUccQzZHp8=";
  };
  mods = ["tmux-prefix"];
  launcher = prev.writeShellScript "herdr-app" ''
    dest="''${XDG_CONFIG_HOME:-$HOME/.config}/herdr-app/mods"
    mkdir -p "$dest"
    ${prev.lib.concatMapStrings (mod: ''
      ln -sfn ${layoutExamples}/${mod}/mods/${mod} "$dest/${mod}"
    '') mods}
    exec ${prev.${name}}/bin/herdr-app "$@"
  '';
in {
  ${name} = prev.symlinkJoin {
    name = "${name}-with-mods";
    paths = [prev.${name}];
    postBuild = ''
      rm $out/bin/herdr-app
      ln -s ${launcher} $out/bin/herdr-app
    '';
  };
}
