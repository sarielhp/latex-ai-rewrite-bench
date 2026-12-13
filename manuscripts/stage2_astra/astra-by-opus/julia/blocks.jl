# Regenerate: julia julia/blocks.jl (from the manuscript directory).
using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings
include(joinpath(@__DIR__, "common.jl"))

function blocks()
    open_ipe(figpath("blocks"); outputs=(:ipe, :pdf), width=380.0, height=120.0, preview=false) do fig
        add_preamble!(fig, PREAMBLE)
        x0, li, bl, l1 = 40.0, 150.0, 90.0, 330.0     # 0, ell_i, block width, ell_{i+1}
        rows = [(92.0, L"w_{u}", nothing), (58.0, L"w_{u^\frown a}", 25.0), (28.0, L"w_{u^\frown b}", 62.0)]
        for (y, lab, pos) in rows
            draw_label!(fig, x0-6, y-3, lab; halign=:right)
            draw_segment!(fig, point(x0, y), point(li, y); stroke=:black, pen=:heavier)
            pos === nothing && continue
            draw_box!(fig, li, y-5, li+bl, y+5; stroke=:blue, fill=:lightblue, opacity="30%")
            draw_segment!(fig, point(li+pos, y-5), point(li+pos, y+5); stroke=:red, pen=:fat)
            draw_label!(fig, li+pos, y+8, L"1"; halign=:center, stroke=:red, size=:small)
            draw_segment!(fig, point(li+bl, y), point(l1, y); stroke=:black, dash=:dashed)
        end
        for (x, lab) in [(li, L"\ell_i"), (li+bl, L"\ell_i+\mu"), (l1, L"\ell_{i+1}")]
            draw_segment!(fig, point(x, 12.0), point(x, 100.0); stroke=:darkgray, pen=:normal, dash=:dotted)
            draw_label!(fig, x, 2.0, lab; halign=:center)
        end
        draw_label!(fig, x0, 2.0, L"0"; halign=:center)
    end
end
blocks()
