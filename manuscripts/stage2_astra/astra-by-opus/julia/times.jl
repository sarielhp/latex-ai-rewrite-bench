# Regenerate: julia julia/times.jl (from the manuscript directory).
using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings
using Random
include(joinpath(@__DIR__, "common.jl"))


function times()
    open_ipe(figpath("times"); outputs=(:ipe, :pdf), width=360.0, height=150.0, preview=false) do fig
        add_preamble!(fig, PREAMBLE)
        x0, x1, y0, y1, t = 30.0, 330.0, 20.0, 135.0, 62.0
        draw_box!(fig, x0, y0, x1, t; stroke=:blue, fill=:lightblue, opacity="30%")
        draw_segment!(fig, point(x0, y0), point(x1, y0); arrow=:normal)
        draw_segment!(fig, point(x0, y0), point(x0, y1); arrow=:normal)
        draw_label!(fig, x1, y0-12, L"\delta"; halign=:center)
        draw_label!(fig, x0-4, y1-6, L"\chi"; halign=:right)
        draw_label!(fig, x0-4, t-3, L"t"; halign=:right, stroke=:blue)
        draw_label!(fig, x1-4, t+5, L"U_{\delta,t}"; halign=:right, stroke=:blue)
        draw_label!(fig, x0, y0-12, L"0"; halign=:center)
        draw_label!(fig, (x0+x1)/2, y0-14, L"\text{indices }\beta<\delta"; halign=:center, size=:small)
        rng = MersenneTwister(7)
        for k in 1:46
            x = x0 + 6.0k
            x > x1-8 && break
            y = y0 + 8 + 100rand(rng)
            draw_point!(fig, point(x, y); size=:small)
        end
        # indices of correct fragments g|alpha: red, infinitely many below t
        for k in 1:9
            x = x0 + 31.0k + 3
            y = isodd(k) ? y0 + 10 + 3k : y0 + 60 + 6k
            draw_point!(fig, point(x, min(y, y1-8)); stroke=:red, fill=:red, shape=:fsquare)
        end
    end
end
times()
