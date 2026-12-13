#!/usr/bin/env julia
# Figure "engine": the sets of surviving candidate pairs shrink with every test.
# Regenerate: julia julia/engine.jl

using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings
include(joinpath(@__DIR__, "common.jl"))

const XS = [128.0 + 21 * k for k in 0:11]     # the candidate pairs
const NBLUE = 3                               # pairs correct for g
# number of pairs alive at stage j, and the label of the row
const STAGES = [(12, L"V_\delta(\bar g_0)=P_\delta"), (10, L"V_\delta(\bar g_1)"),
                (8, L"V_\delta(\bar g_2)"), (7, L"V_\delta(\bar g_3)")]

emit(@__FILE__; width = 420, height = 150) do fig
    # the pairs that survive every test
    draw_box!(fig, XS[1] - 9, 22, XS[NBLUE] + 9, 131; stroke = :blue, fill = :blue,
              dash = :dotted, opacity = "10%")
    for (j, (alive, name)) in enumerate(STAGES)
        y = 145.0 - 25 * j
        lab!(fig, XS[1] - 18, y - 3, name; halign = :right)
        for k in 1:alive
            if k <= NBLUE
                dot!(fig, XS[k], y; stroke = :blue, fill = :blue, size = :large)
            else
                dot!(fig, XS[k], y; stroke = :black, fill = :black)
            end
        end
        if j > 1
            before = STAGES[j - 1][1]
            for k in (alive + 1):before
                dot!(fig, XS[k], y; stroke = :red, fill = :red, shape = :cross,
                     size = :large)
            end
            lab!(fig, XS[before] + 14, y - 3, latexstring("g_{$(j - 2)}");
                 halign = :left, stroke = :red)
        end
    end
    lab!(fig, XS[1] - 30, 22, L"\vdots"; halign = :right)
    lab!(fig, XS[5], 22, L"\vdots")
end
