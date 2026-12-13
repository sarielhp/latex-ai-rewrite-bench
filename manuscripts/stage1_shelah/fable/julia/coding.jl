#!/usr/bin/env julia
# Figure "coding": the join of chi functions and the decoding functions.
# Regenerate: julia julia/coding.jl

using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings
include(joinpath(@__DIR__, "common.jl"))

const XA, XB = 80.0, 330.0     # horizontal extent of the rows
const XALPHA = 215.0           # the column alpha
const ROWS = [(178.0, L"g_0"), (156.0, L"g_1"), (112.0, L"g_\eps")]
const YG = 40.0                # the row of the join g

emit(@__FILE__; width = 400, height = 215) do fig
    # the column alpha
    draw_box!(fig, XALPHA - 8, 86, XALPHA + 8, 190; stroke = :blue, fill = :blue,
              dash = :dotted, opacity = "10%")
    for (y, name) in ROWS
        seg!(fig, XA, y, XB, y)
        lab!(fig, XA - 8, y - 3, name; halign = :right)
        dot!(fig, XALPHA, y; stroke = :blue, fill = :blue)
    end
    lab!(fig, XA - 12, 131, L"\vdots"; halign = :right)
    lab!(fig, XA - 12, 88, L"\vdots"; halign = :right)
    lab!(fig, XALPHA + 13, 118, L"g_\eps(\alpha)"; halign = :left, stroke = :blue)
    # the join
    seg!(fig, XA, YG, XB, YG; pen = :fat)
    lab!(fig, XA - 8, YG - 3, L"g"; halign = :right)
    dot!(fig, XALPHA, YG; stroke = :red, fill = :red, size = :large)
    lab!(fig, XALPHA, YG - 15, L"g(\alpha)"; stroke = :red)
    # coding and decoding arrows
    seg!(fig, XALPHA, 83, XALPHA, YG + 7; stroke = :black, pen = :heavier,
         arrow = :normal)
    lab!(fig, XALPHA - 6, 60, L"\cd"; halign = :right)
    draw_curved_arrow!(fig, pt(XALPHA + 7, YG + 3), pt(XALPHA + 62, 78),
                       pt(XALPHA + 7, 105); stroke = GREEN, pen = :heavier,
                       arrow = :normal)
    lab!(fig, XALPHA + 50, 72, L"\cd_\eps"; halign = :left, stroke = GREEN)
    # the common argument
    seg!(fig, XALPHA, YG - 3, XALPHA, YG + 3)
    lab!(fig, XB + 6, YG - 3, L"\lambda"; halign = :left)
    lab!(fig, XALPHA, 196, L"\alpha")
end
