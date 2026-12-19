{ pkgs, palette }:

let
  p = palette;
  bg = p.backgrounds;
  fg = p.foregrounds;
  ac = p.accents;
  an = p.ansi;
  se = p.semantic;
in
pkgs.writeText "umbra-theme.el" (
''
  ;;; umbra-theme.el --- Umbra color theme -*- lexical-binding: t; -*-

  ;; Generated from the Umbra palette. Edit ports/emacs/faces.el, not this file.

  (deftheme umbra
    "${p.meta.description}")

  (let ((bg0       "${bg.bg0}")
        (bg1       "${bg.bg1}")
        (bg2       "${bg.bg2}")
        (bg3       "${bg.bg3}")
        (bg4       "${bg.bg4}")
        (bg5       "${bg.bg5}")

        (fg0       "${fg.fg0}")
        (fg1       "${fg.fg1}")
        (fg2       "${fg.fg2}")
        (fg3       "${fg.fg3}")

        (line      "${p.borders.line}")
        (line-soft "${p.borders.line_soft}")

        (iris      "${ac.iris}")
        (iris-soft "${ac.iris_soft}")
        (mauve     "${ac.mauve}")
        (magenta   "${ac.magenta}")

        (red       "${an.red}")
        (green     "${an.green}")
        (yellow    "${an.yellow}")
        (blue      "${an.blue}")
        (cyan      "${an.cyan}")

        (br-red    "${an.bright.red}")
        (br-green  "${an.bright.green}")
        (br-yellow "${an.bright.yellow}")
        (br-blue   "${an.bright.blue}")
        (br-mag    "${an.bright.magenta}")
        (br-cyan   "${an.bright.cyan}")

        (success   "${se.success}")
        (warn      "${se.warn}")
        (err       "${se.error}")
        (info      "${se.info}"))

''
+ builtins.readFile ./faces.el
)
