# Shared helpers for the figure generators in this directory.
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings

const PREAMBLE = raw"""
\newcommand{\Dia}{\diamondsuit}
\newcommand{\Star}{\diamondsuit^{*}}
\newcommand{\Dl}{(\mathsf{D}\ell)}
\newcommand{\DlStar}{(\mathsf{D}\ell)^{*}}
\newcommand{\Fam}{\mathcal F}
"""

figpath(name) = joinpath(@__DIR__, "..", "figs", name)

"Arrow from p to q, shortened by `gap` at both ends."
function arrow!(fig, p, q; gap=4.0, stroke=:black, pen=:normal, dash=:solid)
    dx, dy = q[1]-p[1], q[2]-p[2]
    n = sqrt(dx^2+dy^2)
    a = point(p[1]+gap*dx/n, p[2]+gap*dy/n)
    b = point(q[1]-gap*dx/n, q[2]-gap*dy/n)
    draw_segment!(fig, a, b; stroke=stroke, pen=pen, dash=dash, arrow=:normal)
end
