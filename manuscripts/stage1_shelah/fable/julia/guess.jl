#!/usr/bin/env julia
# Figure "guess": a diamond sequence guessing g at delta but not at delta'.
# Regenerate: julia julia/guess.jl

using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings
include(joinpath(@__DIR__, "common.jl"))

const X0, Y0 = 40.0, 30.0          # origin
const XD, XD2, XL = 170.0, 262.0, 340.0   # delta, delta', lambda

g(x) = Y0 + 52 + 26 * sin((x - X0) / 36) + 0.11 * (x - X0)
wrong(x) = Y0 + 30 + 17 * cos((x - X0) / 27) + 0.14 * (x - X0)

emit(@__FILE__; width = 380, height = 190) do fig
    # the square delta x delta in which g_delta lives
    draw_box!(fig, X0, Y0, XD, Y0 + (XD - X0); stroke = :blue, fill = :blue,
              pen = :normal, dash = :dotted, opacity = "10%")
    # axes
    seg!(fig, X0, Y0, XL + 12, Y0; arrow = :normal)
    seg!(fig, X0, Y0, X0, Y0 + 150; arrow = :normal)
    for x in (XD, XD2)
        seg!(fig, x, Y0 - 3, x, Y0 + 3)
        seg!(fig, x, Y0 + 3, x, Y0 + 138; dash = :dashed, pen = :normal)
    end
    # the wrong guess at delta'
    path!(fig, [pt(x, wrong(x)) for x in X0:2.0:XD2]; stroke = :red,
          pen = :heavier, dash = :dashed)
    # g, and its part guessed correctly at delta
    path!(fig, [pt(x, g(x)) for x in X0:2.0:XL]; stroke = :black, pen = :heavier)
    path!(fig, [pt(x, g(x)) for x in X0:2.0:XD]; stroke = :blue, pen = :ultrafat)
    # labels
    lab!(fig, XD, Y0 - 13, L"\delta")
    lab!(fig, XD2, Y0 - 13, L"\delta'")
    lab!(fig, XL + 10, Y0 - 13, L"\lambda")
    lab!(fig, XL + 5, g(XL) + 2, L"g"; halign = :left)
    lab!(fig, 72, g(72) + 13, L"g_\delta=g\rest\delta"; stroke = :blue, halign = :left)
    lab!(fig, 222, wrong(222) + 9, L"g_{\delta'}\neq g\rest\delta'"; stroke = :red)
end
