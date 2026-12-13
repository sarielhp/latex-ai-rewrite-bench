# Regenerate: julia julia/roadmap.jl (from the manuscript directory).
using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings
include(joinpath(@__DIR__, "common.jl"))

const W, H = 92.0, 22.0
function node!(fig, x, y, txt; color=:black)
    draw_box!(fig, x-W/2, y-H/2, x+W/2, y+H/2; stroke=color, fill=:white)
    draw_label!(fig, x, y-3, txt; halign=:center, style=:text, size=:small, stroke=color)
end
"Arrow between box centers, clipped at box borders."
function link!(fig, a, b; kw...)
    (x1,y1),(x2,y2) = a, b
    dx, dy = x2-x1, y2-y1
    t1 = min(abs(dx) > 0 ? (W/2)/abs(dx) : Inf, abs(dy) > 0 ? (H/2)/abs(dy) : Inf)
    p = point(x1+t1*dx, y1+t1*dy); q = point(x2-t1*dx, y2-t1*dy)
    arrow!(fig, p, q; gap=2.5, kw...)
end

function roadmap()
    open_ipe(figpath("roadmap"); outputs=(:ipe, :pdf), width=420.0, height=250.0, preview=false) do fig
        add_preamble!(fig, PREAMBLE)
        c1, c2, c3 = 65.0, 210.0, 355.0
        N = Dict(
          :pre => (c1, 225.0), :pri => (c1, 185.0), :ext => (c1, 145.0), :suc => (c1, 105.0), :rank => (c1, 65.0),
          :for => (c2, 225.0), :lad => (c2, 165.0), :uni => (c2, 125.0), :rea => (c2, 85.0), :fil => (c2, 25.0),
          :coh => (c3, 165.0), :tre => (c3, 125.0), :pre2 => (c3, 85.0), :mit => (c3, 45.0))
        draw_label!(fig, c1, 243.0, "ZFC theorems"; halign=:center, style=:text, size=:small, stroke=:blue)
        draw_label!(fig, (c2+c3)/2, 243.0, "consistency results"; halign=:center, style=:text, size=:small, stroke=:red)
        txt = Dict(:pre=>"preliminaries", :pri=>"guessing principles", :ext=>"extraction lemma",
          :suc=>"successor theorem", :rank=>"exceptional cofinality", :for=>"forcing primer",
          :lad=>"ladder systems", :uni=>"uniformization", :rea=>"adding reals", :fil=>"filter counterexample",
          :coh=>"Cohen subsets", :tre=>"tree power", :pre2=>"preparation", :mit=>"Mitchell model")
        for (k, v) in N
            node!(fig, v..., txt[k]; color = k in (:pre,:pri,:ext,:suc,:rank) ? :blue : (k == :for ? :black : :red))
        end
        for (a,b) in [(:pre,:pri),(:pri,:ext),(:ext,:suc),(:suc,:rank),(:pre,:for),(:for,:lad),(:lad,:uni),
                      (:uni,:rea),(:suc,:rea),(:for,:coh),(:coh,:tre),(:tre,:pre2),(:rea,:tre),(:pre2,:mit),(:rank,:fil)]
            link!(fig, N[a], N[b])
        end
    end
end
roadmap()
