# Run julia julia/rounds.jl from the manuscript directory.
using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings
include(joinpath(@__DIR__, "common.jl"))

function dependency!(fig, x, y, target)
    start = point(x + 16, y)
    finish = point(x + 94, target)
    angle = atan(target - y, 78)
    draw_segment!(fig, start, finish; stroke=:blue, pen=:heavier)
    for theta in (angle - 0.45, angle + 0.45)
        wing = point(x + 94 - 6cos(theta), target - 6sin(theta))
        draw_segment!(fig, wing, finish; stroke=:blue, pen=:heavier)
    end
end

function rounds()
    stem = figpath("rounds")
    open_ipe(stem; outputs=(:ipe, :pdf), width=356.0, height=115.0, preview=false) do fig
        add_preamble!(fig, PREAMBLE)
        for (col, title) in enumerate((L"\mathrm{Round}\ n+2", L"\mathrm{Round}\ n+1", L"\mathrm{Round}\ n"))
            x = 68.0 + 110(col - 1)
            draw_label!(fig, x, 99.0, title; halign=:center)
            for row in 1:col
                y = 14.0 + 29(row - 1)
                draw_label!(fig, x, y - 3, latexstring("\\xi=", row); halign=:center)
                col == 3 && continue
                for later in (row + 1):(col + 1)
                    dependency!(fig, x, y, 14.0 + 29(later - 1))
                end
            end
        end
    end
end
rounds()
