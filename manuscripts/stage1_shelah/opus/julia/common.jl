# Shared helpers for the figures of the Sh:922 rewrite.
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings

const RED = ipe_rgb(1.0, 0.0, 0.0)
const BLUE = ipe_rgb(0.0, 0.0, 1.0)
const GREEN = ipe_rgb(0.0, 0.6, 0.0)

const PREAMBLE = raw"""
\usepackage{amssymb}
\newcommand{\rest}{\restriction}
"""

pt(x, y) = Point(Float64(x), Float64(y))

function check_artifacts(art)
    for path in (art.ipe, art.pdf)
        isfile(path) && filesize(path) > 0 || error("Missing figure artifact: $path")
        println(path)
    end
end

function out_base(file)
    root = normpath(joinpath(@__DIR__, ".."))
    joinpath(root, "figs", splitext(basename(file))[1])
end
