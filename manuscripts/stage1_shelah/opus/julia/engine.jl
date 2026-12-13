#!/usr/bin/env julia
# Elimination of candidate pairs in the Engine Lemma.
# Regenerate: julia julia/engine.jl
using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings
include(joinpath(@__DIR__, "common.jl"))

function main()
    NS = 4          # survivor pairs (coming from B)
    NO = 6          # other pairs, eliminated one per round
    rows = 5
    dx, dy = 18.0, 26.0
    X0, Y0 = 70.0, 12.0
    art = open_ipe(out_base(@__FILE__); outputs=(:ipe, :pdf), preview=false,
                   width=X0 + (NS + NO) * dx + 40, height=Y0 + rows * dy + 22) do fig
        add_preamble!(fig, PREAMBLE)
        for r in 0:rows-1
            y = Y0 + (rows - 1 - r) * dy
            lab = r == rows - 1 ? L"\vdots" : latexstring("V^{$r}_\\delta")
            draw_label!(fig, X0 - 26, y - 3, lab; halign=:right)
            r == rows - 1 && continue
            # survivors
            for j in 1:NS
                draw_point!(fig, pt(X0 + (j - 1) * dx, y); stroke=BLUE, fill=BLUE, shape=:disk)
            end
            # others: those with index > r remain; index == r+1 is removed next
            for j in 1:NO
                x = X0 + (NS + j - 1) * dx + 8
                if j > r
                    draw_point!(fig, pt(x, y); stroke=:black, fill=:white, shape=:circle)
                    if j == r + 1
                        draw_segment!(fig, pt(x - 4, y - 4), pt(x + 4, y + 4); stroke=RED, pen=:heavier)
                        draw_segment!(fig, pt(x - 4, y + 4), pt(x + 4, y - 4); stroke=RED, pen=:heavier)
                    end
                end
            end
            draw_box!(fig, X0 - 8, y - 8, X0 + (NS + NO - 1) * dx + 16, y + 8; stroke=:black, pen=:normal)
            if r < rows - 2
                draw_segment!(fig, pt(X0 - 16, y - 9), pt(X0 - 16, y - dy + 9); arrow=:normal)
            end
        end
        draw_label!(fig, X0 + (NS - 1) * dx / 2, Y0 + rows * dy - 10,
                    L"(\alpha,\beta),\ \alpha\in B"; halign=:center, stroke=BLUE)
    end
    check_artifacts(art)
end
main()
