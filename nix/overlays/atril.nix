# Fix zoom dropdown being empty on open and viewport blank.
# See https://github.com/mate-desktop/atril/issues/674
final: prev: let
  name = "atril";
in {
  ${name} = prev.${name}.overrideAttrs (finalAttrs: prevAttrs: {
    patches = (prevAttrs.patches or []) ++ [./atril-zoom-open-dpi.patch];
  });
}
