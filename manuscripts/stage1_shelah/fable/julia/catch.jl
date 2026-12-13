#!/usr/bin/env julia
# Figure "catch": the catching lemma as a scatter plot of rho(alpha).
# Regenerate: julia julia/catch.jl

using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings
include(joinpath(@__DIR__, "common.jl"))

const X0, Y0 = 50.0, 30.0
const XD, YC = 330.0, 160.0    # delta on the horizontal axis, chi on the vertical
const YE = 82.0                # the level eps

# heights rho(alpha) of the plotted points (deterministic)
const HEIGHTS = [58, 128, 70, 104, 47, 142, 66, 118, 54, 76, 133, 62, 98, 45,
                 147, 60, 72, 121, 52, 139, 64, 49]

emit(@__FILE__; width = 380, height = 195) do fig
    # the region below level eps
    draw_box!(fig, X0, Y0, XD, YE; stroke = :none, fill = :blue, opacity = "10%")
    seg!(fig, X0, Y0, XD + 16, Y0; arrow = :normal)
    seg!(fig, X0, Y0, X0, YC + 16; arrow = :normal)
    seg!(fig, XD, Y0, XD, YC; dash = :dashed)
    seg!(fig, X0, YC, XD, YC; dash = :dashed)
    seg!(fig, X0, YE, XD, YE; stroke = :blue, pen = :heavier)
    for (k, hgt) in enumerate(HEIGHTS)
        x = X0 + 14 + (XD - X0 - 14) * (1 - 0.86^(k - 1))
        y = Y0 + (hgt - 30) * (YC - Y0 - 8) / 125
        if y <= YE
            dot!(fig, x, y; stroke = :blue, fill = :blue)
        else
            dot!(fig, x, y; stroke = :black, fill = :black, shape = :circle)
        end
    end
    lab!(fig, XD, Y0 - 13, L"\delta")
    lab!(fig, (X0 + XD) / 2, Y0 - 13, L"\alpha\in A")
    lab!(fig, X0 - 7, YC - 3, L"\chi"; halign = :right)
    lab!(fig, X0 - 7, YE - 3, L"\eps"; halign = :right, stroke = :blue)
    lab!(fig, X0 - 7, 126, L"\rho(\alpha)"; halign = :right)
end
