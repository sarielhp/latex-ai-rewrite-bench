# Regenerate with: julia julia/rounds.jl (from 01/)
using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings

function make_rounds()
    stem = joinpath(@__DIR__, "..", "figs", "rounds")
    mkpath(dirname(stem))
    open_ipe(stem; outputs=(:ipe, :pdf), width=380.0, height=128.0, preview=false) do fig
        col_xs = [70.0, 190.0, 310.0]
        titles = [L"\mathrm{Round}\ n+2", L"\mathrm{Round}\ n+1", L"\mathrm{Round}\ n"]

        for (col, (x, title)) in enumerate(zip(col_xs, titles))
            draw_label!(fig, x, 112.0, title; halign=:center)
            for row in 1:col
                y = 22.0 + 32.0 * (row - 1)
                draw_box!(fig, x - 24.0, y - 10.0, x + 24.0, y + 10.0;
                          stroke=:none, fill=:blue, opacity="10%")
                draw_box!(fig, x - 24.0, y - 10.0, x + 24.0, y + 10.0;
                          stroke=:black, fill=:none, pen=:normal)
                draw_label!(fig, x, y, latexstring("\\xi = ", row); halign=:center, valign=:center)
                col == 3 && continue
                x_next = col_xs[col + 1]
                for later in (row + 1):(col + 1)
                    y_next = 22.0 + 32.0 * (later - 1)
                    # Stop arrow cleanly outside box boundaries with visible gap
                    draw_segment!(fig, x + 28.0, y, x_next - 28.0, y_next; stroke=:blue, pen=:heavier, arrow=:normal)
                end
            end
        end
    end
end

make_rounds()
