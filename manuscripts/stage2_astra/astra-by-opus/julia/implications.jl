# Regenerate: julia julia/implications.jl (from the manuscript directory).
using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings
include(joinpath(@__DIR__, "common.jl"))

function implications()
    open_ipe(figpath("implications"); outputs=(:ipe, :pdf), width=300.0, height=130.0, preview=false) do fig
        add_preamble!(fig, PREAMBLE)
        L1, R1, T, B = 60.0, 240.0, 105.0, 25.0
        draw_label!(fig, L1, T-4, L"\Star_S"; halign=:center)
        draw_label!(fig, R1, T-4, L"\DlStar_S"; halign=:center)
        draw_label!(fig, L1, B-4, L"\Dia_S"; halign=:center)
        draw_label!(fig, R1, B-4, L"\Dl_S"; halign=:center)
        # ZFC implications (solid)
        arrow!(fig, point(L1+22, T+4), point(R1-26, T+4); pen=:heavier)
        arrow!(fig, point(L1+22, B+4), point(R1-26, B+4); pen=:heavier)
        arrow!(fig, point(R1-6, T-12), point(R1-6, B+12); pen=:heavier)
        arrow!(fig, point(L1-6, T-12), point(L1-6, B+12); pen=:heavier)
        draw_label!(fig, L1-12, (T+B)/2-3, "Kunen"; halign=:right, style=:text, size=:small)
        # successor-only converses (dashed, blue)
        arrow!(fig, point(R1-26, T-6), point(L1+22, T-6); stroke=:blue, dash=:dashed)
        arrow!(fig, point(R1-26, B-6), point(L1+22, B-6); stroke=:blue, dash=:dashed)
        draw_label!(fig, (L1+R1)/2, T-20, L"\lambda=\chi^+"; halign=:center, stroke=:blue, size=:small)
        draw_label!(fig, (L1+R1)/2, B-20, L"\lambda=\chi^+"; halign=:center, stroke=:blue, size=:small)
    end
end
implications()
