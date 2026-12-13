#!/usr/bin/env julia
# Figure "snr": the two cases in the proof of the dichotomy theorem.
# Regenerate: julia julia/snr.jl

using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings
include(joinpath(@__DIR__, "common.jl"))

const Y0, YK, YG = 30.0, 140.0, 66.0   # axis, kappa, gamma
const W = 160.0                        # width of a panel

function frame!(fig, x0)
    seg!(fig, x0, Y0, x0 + W + 12, Y0; arrow = :normal)
    seg!(fig, x0, Y0, x0, YK + 14; arrow = :normal)
    seg!(fig, x0 + W, Y0, x0 + W, YK; dash = :dashed)
    seg!(fig, x0, YK, x0 + W, YK; dash = :dashed)
    lab!(fig, x0 + W, Y0 - 13, L"\delta")
    lab!(fig, x0 + W / 2, Y0 - 13, L"\zeta")
    lab!(fig, x0 - 6, YK - 3, L"\kappa"; halign = :right)
    lab!(fig, x0 - 6, 100, L"h(\zeta)"; halign = :right)
end

emit(@__FILE__; width = 440, height = 175) do fig
    # left panel: stationarily many zeta at level <= gamma
    xl = 50.0
    draw_box!(fig, xl, Y0, xl + W, YG; stroke = :none, fill = :blue, opacity = "10%")
    frame!(fig, xl)
    seg!(fig, xl, YG, xl + W, YG; stroke = :blue, pen = :heavier)
    lab!(fig, xl - 6, YG - 3, L"\gamma"; halign = :right, stroke = :blue)
    low = [44, 58, 39, 52, 62, 47, 55, 41, 60, 50, 45, 57, 42, 53]
    high = [92, 118, 104, 127, 86, 111]
    for (k, y) in enumerate(low)
        dot!(fig, xl + 9 + (W - 14) * (k - 1) / (length(low) - 1), y;
             stroke = :blue, fill = :blue)
    end
    for (k, y) in enumerate(high)
        dot!(fig, xl + 20 + (W - 40) * (k - 1) / (length(high) - 1), y;
             stroke = :black, fill = :black, shape = :circle)
    end
    # right panel: h increases to kappa along a club of delta
    xr = 270.0
    frame!(fig, xr)
    n = 13
    pts = [pt(xr + 8 + (W - 10) * (1 - 0.80^(k - 1)),
              Y0 + 8 + (YK - Y0 - 10) * (1 - 0.80^(k - 1))) for k in 1:n]
    for k in 1:(n - 1)
        a, b = pts[k], pts[k + 1]
        path!(fig, [a, pt(b[1], a[2]), b]; stroke = GREEN, pen = :normal)
    end
    for p in pts
        draw_point!(fig, p; stroke = GREEN, fill = GREEN)
    end
end
