# Regenerate with julia julia/split.jl from the manuscript directory.
using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings

function split_diagram()
    stem = joinpath(@__DIR__, "..", "figs", "split")
    open_ipe(stem; outputs=(:ipe, :pdf), width=370.0, height=107.0, preview=false) do fig
        draw_label!(fig, 12.0, 50.0, L"p_s")
        draw_segment!(fig,point(36.0,52.0),point(123.0,52.0);pen=:heavier)
        draw_label!(fig,123.0,34.0,L"m_s"; halign=:center)
        for (y,bit,title,stop) in [(84.0,L"0",L"p_{s^\frown 0}",282.0), (20.0,L"1",L"p_{s^\frown 1}",308.0)]
            draw_segment!(fig,point(123.0,52.0),point(166.0,y);stroke=:blue,pen=:heavier)
            draw_segment!(fig,point(166.0,y),point(stop,y);stroke=:blue,pen=:heavier)
            draw_segment!(fig,point(stop,y-4),point(stop,y+4);stroke=:blue)
            draw_label!(fig,177.0,y+6,bit;halign=:center,stroke=:blue)
            draw_label!(fig,stop+9,y-2,title;halign=:left,stroke=:blue)
        end
    end
end
split_diagram()
