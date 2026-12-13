# Run julia julia/blocks.jl from the manuscript directory.
using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings

function blocks()
    stem = joinpath(@__DIR__, "..", "figs", "blocks")
    open_ipe(stem; outputs=(:ipe, :pdf), width=386.0, height=106.0, preview=false) do fig
        for (y, stop, name) in [(71.,108.,L"u\!\upharpoonright 1"),(43.,220.,L"u\!\upharpoonright 2"),(15.,332.,L"u\!\upharpoonright 3")]
            draw_segment!(fig, point(14.,y),point(stop,y))
            draw_label!(fig,stop+8,y-3,name;halign=:left)
            for (x,offset) in [(36.,27.),(148.,49.),(260.,15.)]
                x < stop || continue
                for v in (x, x+72)
                    draw_segment!(fig,point(v,y-4),point(v,y+4))
                end
                draw_segment!(fig,point(x+offset,y),point(x+offset,y+12); stroke=:blue, pen=:heavier)
            end
        end
        for (k,x) in enumerate((36.,148.,260.))
            draw_label!(fig,x,90.,latexstring("x_{i_",k-1,"}");halign=:center)
            draw_label!(fig,x+72,90.,latexstring("x_{i_",k-1,"}+\\mu_j");halign=:center)
        end
    end
end
blocks()
