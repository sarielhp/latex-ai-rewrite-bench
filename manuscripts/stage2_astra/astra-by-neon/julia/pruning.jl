# Regenerate with: julia julia/pruning.jl (from 01/)
using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings

function make_pruning()
    stem = joinpath(@__DIR__, "..", "figs", "pruning")
    mkpath(dirname(stem))
    open_ipe(stem; outputs=(:ipe, :pdf), width=400.0, height=120.0, preview=false) do fig
        for (left, title, keep) in [(44.0, L"V_i(\delta)", false), (248.0, L"V_{i+1}(\delta)", true)]
            draw_label!(fig, left + 65.0, 102.0, title; halign=:center)
            # Vertical boundary lines at 0 and \delta
            draw_segment!(fig, left, 22.0, left, 86.0; stroke=:black, pen=:normal)
            draw_segment!(fig, left + 130.0, 22.0, left + 130.0, 86.0; stroke=:black, pen=:normal)
            draw_label!(fig, left, 8.0, L"0"; halign=:center)
            draw_label!(fig, left + 130.0, 8.0, L"\delta"; halign=:center)

            for (row, len) in enumerate((44.0, 74.0, 96.0, 114.0))
                y = 84.0 - 15.0 * row
                if row == 2
                    keep && continue
                    draw_segment!(fig, left, y, left + len, y; stroke=:red, pen=:heavier, dash=:dashed)
                    draw_label!(fig, left - 12.0, y, L"p"; halign=:center, valign=:center, stroke=:red)
                else
                    draw_segment!(fig, left, y, left + len, y; stroke=:blue, pen=:heavier)
                end
            end
        end
        draw_segment!(fig, 192.0, 54.0, 230.0, 54.0; stroke=:black, pen=:heavier, arrow=:normal)
    end
end

make_pruning()
