#!/usr/bin/env julia
# Cofinality pigeonhole in the proof of the Main Theorem.
# Regenerate: julia julia/pigeonhole.jl
using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings
using Random
include(joinpath(@__DIR__, "common.jl"))

function main()
    rng = MersenneTwister(922)
    X0, Y0, D, TOP, EST = 20.0, 15.0, 260.0, 120.0, 55.0   # delta_* at X0+D, chi at Y0+TOP
    art = open_ipe(out_base(@__FILE__); outputs=(:ipe, :pdf), preview=false,
                   width=X0 + D + 40, height=Y0 + TOP + 25) do fig
        add_preamble!(fig, PREAMBLE)
        # axes
        draw_segment!(fig, pt(X0, Y0), pt(X0 + D + 25, Y0); arrow=:normal)
        draw_segment!(fig, pt(X0, Y0), pt(X0, Y0 + TOP + 12); arrow=:normal)
        draw_label!(fig, X0 + D + 27, Y0 - 3, L"\alpha"; halign=:left)
        draw_label!(fig, X0 - 4, Y0 + TOP + 8, L"\varepsilon"; halign=:right)
        draw_label!(fig, X0 - 4, Y0 + TOP - 3, L"\chi"; halign=:right)
        draw_segment!(fig, pt(X0 - 2, Y0 + TOP), pt(X0 + D, Y0 + TOP); stroke=:black, pen=:normal, dash=:dotted)
        # delta_*
        draw_segment!(fig, pt(X0 + D, Y0), pt(X0 + D, Y0 + TOP); stroke=:black, dash=:dashed)
        draw_label!(fig, X0 + D, Y0 - 11, L"\delta_*"; halign=:center)
        # epsilon_* line
        draw_segment!(fig, pt(X0, Y0 + EST), pt(X0 + D, Y0 + EST); stroke=GREEN, pen=:fat)
        draw_label!(fig, X0 - 4, Y0 + EST - 3, L"\bar\varepsilon"; halign=:right, stroke=GREEN)
        # points (alpha, eps_alpha)
        for i in 1:40
            x = D * (1 - 0.91^i)
            below = i % 3 != 0
            y = below ? 6 + (EST - 12) * rand(rng) : EST + 8 + (TOP - EST - 16) * rand(rng)
            if below
                draw_point!(fig, pt(X0 + x, Y0 + y); stroke=BLUE, fill=BLUE, size=:normal, shape=:disk)
            else
                draw_point!(fig, pt(X0 + x, Y0 + y); stroke=RED, fill=:white, size=:normal, shape=:circle)
            end
        end
        draw_label!(fig, X0 + 60, Y0 + EST - 14, L"B"; halign=:center, stroke=BLUE)
    end
    check_artifacts(art)
end
main()
