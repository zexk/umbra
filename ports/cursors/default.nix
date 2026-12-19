# The X11 core cursors (the cursor font every X server ships) recolored in
# Umbra, as an Xcursor theme at 16, 32 and 48 px. fillColor replaces the font's
# black, outlineColor its white. Argument names avoid package names, which
# callPackage would fill in (nixpkgs has a package called outline).
{
  pkgs,
  palette,
  fillColor ? palette.backgrounds.bg0,
  outlineColor ? palette.foregrounds.fg0,
  themeName ? "umbra-cursors",
}:

pkgs.runCommand themeName
  {
    nativeBuildInputs = [
      pkgs.python3
      pkgs.xcursorgen
    ];
    passthru = { inherit themeName; };
  }
  ''
    tar -xf ${pkgs.font-cursor-misc.src}
    work=$PWD/png
    python3 -I ${./gen.py} font-cursor-misc-*/cursor.bdf '${fillColor}' '${outlineColor}' "$work"

    theme=$out/share/icons/${themeName}
    mkdir -p "$theme/cursors"
    for cfg in "$work"/*.cfg; do
      (cd "$work" && xcursorgen "$cfg" "$theme/cursors/$(basename "$cfg" .cfg)")
    done
    grep -v '^#' ${./aliases} | while read -r alias target; do
      [ -e "$theme/cursors/$alias" ] || ln -s "$target" "$theme/cursors/$alias"
    done
    printf '[Icon Theme]\nName=${themeName}\nComment=X11 core cursors in Umbra colors\n' > "$theme/index.theme"
  ''
