# Regenerate with: julia julia/split.jl (from 01/)
using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings

function make_split()
    stem = joinpath(@__DIR__, "..", "figs", "split")
    mkpath(dirname(stem))
    open_ipe(stem; outputs=(:ipe, :pdf), width=390.0, height=118.0, preview=false) do fig
        add_preamble!(fig, raw"\usepackage{amssymb}")
        # Prefix p_s
        draw_label!(fig, 16.0, 58.0, L"p_s"; halign=:center, valign=:center)
        draw_segment!(fig, 36.0, 58.0, 128.0, 58.0; stroke=:black, pen=:heavier)
        draw_point!(fig, 128.0, 58.0; stroke=:black, fill=:black, size=:normal)
        draw_label!(fig, 128.0, 40.0, L"m_s"; halign=:center, valign=:center)

        # Two branches: bit 0 (blue, upper) and bit 1 (red, lower)
        branches = [
            (92.0, L"0", L"p_{s^\frown 0}", 290.0, :blue),
            (24.0, L"1", L"p_{s^\frown 1}", 320.0, :red),
        ]
        for (y, bit, lbl, stop, col) in branches
            draw_segment!(fig, 128.0, 58.0, 174.0, y; stroke=col, pen=:heavier)
            draw_segment!(fig, 174.0, y, stop, y; stroke=col, pen=:heavier)
            draw_segment!(fig, stop, y - 5.0, stop, y + 5.0; stroke=col, pen=:heavier)
            draw_label!(fig, 184.0, y + (y > 58 ? 10.0 : -11.0), bit; halign=:center, valign=:center, stroke=col)
            draw_label!(fig, stop + 10.0, y, lbl; halign=:left, valign=:center, stroke=col)
        end
    end
end

make_split()
