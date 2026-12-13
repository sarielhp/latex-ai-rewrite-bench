# Shared helpers for the figure generators of diamonds.tex.
# Each generator starts with `using QuickEnv` and then includes this file.

using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings

# Macros of ../prefix.tex that occur in figure labels.
const PREAMBLE = raw"""
\newcommand{\rest}{\mathord{\restriction}}
\newcommand{\cd}{\mathrm{cd}}
\newcommand{\eps}{\varepsilon}
\newcommand{\seq}[1]{\langle #1\rangle}
"""

const GREEN = ipe_rgb(0, 0.6, 0)

pt(x, y) = point(Float64(x), Float64(y))

seg!(fig, x1, y1, x2, y2; kw...) = draw_segment!(fig, pt(x1, y1), pt(x2, y2); kw...)
lab!(fig, x, y, s; kw...) = draw_label!(fig, pt(x, y), s; kw...)
dot!(fig, x, y; kw...) = draw_point!(fig, pt(x, y); kw...)
path!(fig, pts; kw...) = draw_polygon!(fig, pts; close = false, kw...)

"""
    emit(draw, file; width, height)

Write `../figs/<stem>.ipe` and `../figs/<stem>.pdf`, where `<stem>` is the
basename of the generator `file`.
"""
function emit(draw, file; width, height)
    stem = splitext(basename(file))[1]
    base = joinpath(normpath(joinpath(dirname(file), "..")), "figs", stem)
    mkpath(dirname(base))
    art = open_ipe(base; outputs = (:ipe, :pdf), width = Float64(width),
                   height = Float64(height), preview = false) do fig
        add_preamble!(fig, PREAMBLE)
        draw(fig)
    end
    for path in (art.ipe, art.pdf)
        isfile(path) && filesize(path) > 0 || error("Missing figure artifact: $path")
        println(path)
    end
end
