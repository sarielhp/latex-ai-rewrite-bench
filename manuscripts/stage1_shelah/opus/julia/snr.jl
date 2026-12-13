#!/usr/bin/env julia
# A function h : delta -> kappa that is strictly increasing on a club C of delta.
# Regenerate: julia julia/snr.jl
using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings
using Random
include(joinpath(@__DIR__, "common.jl"))

function main()
    rng = MersenneTwister(7)
    X0, Y0, D, TOP = 38.0, 18.0, 260.0, 110.0
    art = open_ipe(out_base(@__FILE__); outputs=(:ipe, :pdf), preview=false,
                   width=X0 + D + 40, height=Y0 + TOP + 25) do fig
        add_preamble!(fig, PREAMBLE)
        draw_segment!(fig, pt(X0, Y0), pt(X0 + D + 25, Y0); arrow=:normal)
        draw_segment!(fig, pt(X0, Y0), pt(X0, Y0 + TOP + 12); arrow=:normal)
        draw_label!(fig, X0 + D + 27, Y0 - 3, L"\zeta"; halign=:left)
        draw_label!(fig, X0 - 4, Y0 + TOP + 8, L"h(\zeta)"; halign=:right)
        draw_label!(fig, X0 - 4, Y0 + TOP - 3, L"\kappa"; halign=:right)
        draw_segment!(fig, pt(X0 - 2, Y0 + TOP), pt(X0 + D, Y0 + TOP); dash=:dotted)
        draw_segment!(fig, pt(X0 + D, Y0), pt(X0 + D, Y0 + TOP); dash=:dashed)
        draw_label!(fig, X0 + D, Y0 - 11, L"\delta"; halign=:center)
        # club points c_i accumulating at delta, h strictly increasing towards kappa
        n = 22
        xs = [D * (1 - 0.86^i) for i in 1:n]
        for (i, x) in enumerate(xs)
            y = TOP * (1 - 0.88^i) * 0.97
            draw_point!(fig, pt(X0 + x, Y0 + y); stroke=BLUE, fill=BLUE, shape=:disk)
            draw_segment!(fig, pt(X0 + x, Y0 - 2), pt(X0 + x, Y0 + 2); stroke=BLUE)
        end
        # other points: arbitrary values
        for i in 1:(n - 1)
            x = (xs[i] + xs[i + 1]) / 2
            y = 4 + (TOP - 12) * rand(rng)
            draw_point!(fig, pt(X0 + x, Y0 + y); stroke=:black, fill=:white, shape=:circle)
        end
        draw_label!(fig, X0 + 60, Y0 + 6, L"C"; halign=:center, stroke=BLUE)
    end
    check_artifacts(art)
end
main()
