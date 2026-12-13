# Regenerate with julia julia/pruning.jl from the manuscript directory.
using QuickEnv
include(joinpath(@__DIR__, "common.jl"))
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings

function pruning()
    stem = joinpath(@__DIR__, "..", "figs", "pruning")
    open_ipe(stem; outputs=(:ipe, :pdf), width=385.0, height=116.0, preview=false) do fig
        add_preamble!(fig, PREAMBLE)
        for (left, title, keep) in [(40, L"\Fam^i_\delta", false), (244, L"\Fam^{i+1}_\delta", true)]
            draw_label!(fig, left+58.0, 97.0, title; halign=:center)
            for (row, len) in enumerate((44, 72, 92, 111))
                y = 87.0-15row
                if row == 2
                    keep && continue
                    for step in 0:9:63
                        draw_segment!(fig, point(left+step+0.0,y),point(left+step+5.0,y); stroke=:red, pen=:heavier)
                    end
                    draw_label!(fig, left-14.0,y-2,L"p"; halign=:center,stroke=:red)
                else
                    draw_segment!(fig, point(left+0.0,y),point(left+len+0.0,y); stroke=:blue, pen=:heavier)
                end
            end
            for x in [left+0.0,left+129.0]
                draw_segment!(fig,point(x,20.0),point(x,80.0);stroke=:black)
            end
            draw_label!(fig, left+0.0, 5.0,L"0";halign=:center)
            draw_label!(fig, left+129.0, 5.0,L"\delta";halign=:center)
        end
        draw_label!(fig,202.0,48.0,L"\longrightarrow";halign=:center)
    end
end
pruning()
