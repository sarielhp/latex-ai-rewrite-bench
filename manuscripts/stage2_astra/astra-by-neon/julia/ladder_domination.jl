# Regenerate with: julia julia/ladder_domination.jl (from 01/)
using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings

function make_ladder_domination()
    stem = joinpath(@__DIR__, "..", "figs", "ladder_domination")
    mkpath(dirname(stem))
    open_ipe(stem; outputs=(:ipe, :pdf), width=420.0, height=144.0, preview=false) do fig
        # Axes: domain [0, \delta] and color height [0, \rho]
        y_ax = 34.0
        draw_segment!(fig, 36.0, y_ax, 384.0, y_ax; stroke=:black, pen=:heavier)
        draw_segment!(fig, 36.0, y_ax, 36.0, 132.0; stroke=:black, pen=:normal, arrow=:normal)
        draw_label!(fig, 24.0, 128.0, L"\rho"; halign=:right, valign=:center)
        draw_label!(fig, 36.0, 16.0, L"0"; halign=:center)
        draw_segment!(fig, 384.0, y_ax - 6.0, 384.0, y_ax + 6.0; stroke=:black, pen=:heavier)
        draw_label!(fig, 384.0, 16.0, L"\delta \in S"; halign=:center)

        # Tail cutoff b_\delta
        x_b = 152.0
        draw_box!(fig, x_b, y_ax, 384.0, 126.0; stroke=:none, fill=:blue, opacity="10%")
        draw_segment!(fig, x_b, y_ax - 6.0, x_b, 126.0; stroke=:black, pen=:normal, dash=:dashed)
        draw_label!(fig, x_b, 16.0, L"b_\delta"; halign=:center)

        # Ladder points A_\delta
        xs = [64.0, 96.0, 128.0, 180.0, 224.0, 268.0, 312.0, 352.0]
        u_loc = [78.0, 92.0, 68.0, 56.0, 74.0, 62.0, 80.0, 70.0]
        u_glob = [62.0, 76.0, 84.0, 92.0, 108.0, 98.0, 114.0, 106.0]

        for (x, yl, yg) in zip(xs, u_loc, u_glob)
            draw_point!(fig, x, y_ax; stroke=:black, fill=:black, size=:small)
            if x > x_b
                draw_segment!(fig, x, yl + 4.5, x, yg - 4.5; stroke=:blue, pen=:normal, arrow=:normal)
            end
            draw_point!(fig, x, yl; stroke=:red, fill=:red, size=:normal)
            draw_point!(fig, x, yg; stroke=:blue, fill=:blue, size=:normal)
        end

        draw_label!(fig, 268.0, 134.0, L"u(x) > u_\delta(x)\ \text{on}\ A_\delta \setminus b_\delta"; halign=:center, stroke=:blue)
        draw_label!(fig, 96.0, 106.0, L"u_\delta(x)"; halign=:center, stroke=:red)
        draw_label!(fig, 352.0, 118.0, L"u(x)"; halign=:center, stroke=:blue)
        draw_label!(fig, 268.0, 16.0, L"A_\delta"; halign=:center)
    end
end

make_ladder_domination()
