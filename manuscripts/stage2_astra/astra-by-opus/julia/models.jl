# Regenerate: julia julia/models.jl (from the manuscript directory).
using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings
include(joinpath(@__DIR__, "common.jl"))

# The chain of models in the proof that V^* adds no fresh subset of nu over N_nu.
function models()
    open_ipe(figpath("models"); outputs=(:ipe, :pdf), width=430.0, height=110.0, preview=false) do fig
        add_preamble!(fig, PREAMBLE)
        y = 75.0
        xs = [15.0, 80.0, 165.0, 270.0, 380.0]
        names = [L"V", L"N_\nu", L"W", L"W[c_\nu][L_T]", L"W[c_\nu][L_T][L_C]"]
        halfw = [6.0, 10.0, 8.0, 28.0, 38.0]
        for (x, nm) in zip(xs, names)
            draw_label!(fig, x, y - 3, nm; halign=:center)
        end
        reasons = [L"\mathbb H{\restriction}\nu\times\mathbb M_\nu", L"\mathbb B\times\mathbb B\ \nu\text{-c.c.}",
                   L"\text{Hamkins}", L"\text{ccc}"]
        for k in 1:4
            p = point(xs[k] + halfw[k] + 3, y)
            q = point(xs[k+1] - halfw[k+1] - 3, y)
            draw_segment!(fig, p, q; arrow=:normal)
            draw_label!(fig, (xs[k] + halfw[k] + xs[k+1] - halfw[k+1]) / 2, y + 7, reasons[k];
                        halign=:center, size=:small, stroke=:blue)
        end
        # V^* below the last model
        draw_label!(fig, xs[5], 22.0, L"V^*=W[c_\nu][K]"; halign=:center)
        draw_segment!(fig, point(xs[5], 33.0), point(xs[5], y - 9); arrow=:normal)
        draw_label!(fig, xs[5] - 5, 47.0, L"\subseteq"; halign=:right)
        draw_label!(fig, xs[5] + 5, 47.0, L"\text{lifting}"; halign=:left, size=:small, stroke=:blue)
        draw_label!(fig, 220.0, 40.0, L"\text{steps from }N_\nu\text{ on add no fresh subset of }\nu";
                    halign=:center, size=:small, stroke=:red)
    end
end
models()
