# Regenerate with: julia julia/reflection_rank.jl (from 01/)
using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings

function make_reflection_rank()
    stem = joinpath(@__DIR__, "..", "figs", "reflection_rank")
    mkpath(dirname(stem))
    open_ipe(stem; outputs=(:ipe, :pdf), width=420.0, height=148.0, preview=false) do fig
        add_preamble!(fig, raw"""
\usepackage{amssymb}
\DeclareMathOperator{\cf}{cf}
""")
        green = ipe_rgb(0.0, 0.6, 0.0)

        # Horizontal ordinal axis [0, \delta]
        y_ax = 34.0
        draw_segment!(fig, 34.0, y_ax, 376.0, y_ax; stroke=:black, pen=:heavier)
        draw_segment!(fig, 34.0, y_ax - 6.0, 34.0, y_ax + 6.0; stroke=:black)
        draw_segment!(fig, 376.0, y_ax - 6.0, 376.0, y_ax + 6.0; stroke=:black, pen=:heavier)
        draw_label!(fig, 34.0, 16.0, L"0"; halign=:center)
        draw_label!(fig, 376.0, 16.0, L"\delta \in S \cap B"; halign=:center)

        # Vertical rank axis [0, \kappa] on the left
        draw_segment!(fig, 34.0, y_ax, 34.0, 134.0; stroke=:black, pen=:normal, arrow=:normal)
        draw_label!(fig, 22.0, 130.0, L"\kappa"; halign=:right, valign=:center)

        # Horizontal rank bound line y = i (dashed red)
        y_bound = 82.0
        draw_segment!(fig, 34.0, y_bound, 370.0, y_bound; stroke=:red, pen=:normal, dash=:dashed)
        draw_label!(fig, 22.0, y_bound, L"i"; halign=:right, valign=:center, stroke=:red)
        draw_label!(fig, 376.0, y_bound, L"h \le i"; halign=:left, valign=:center, stroke=:red)

        # Points \beta \in H \cap L with strictly increasing rank (blue) vs bounded stationary T (red)
        pts_blue = [(76.0, 48.0), (138.0, 62.0), (206.0, 88.0), (274.0, 106.0), (334.0, 122.0)]
        for k in 1:(length(pts_blue) - 1)
            p1, p2 = pts_blue[k], pts_blue[k + 1]
            draw_segment!(fig, p1[1], p1[2], p2[1], p2[2]; stroke=:blue, pen=:heavier)
        end
        for (x, y) in pts_blue
            draw_point!(fig, x, y; stroke=:blue, fill=:blue, size=:normal)
        end
        draw_label!(fig, 288.0, 126.0, L"h \text{ on club } C"; halign=:center, stroke=:blue)

        # Bounded points in T \cap H \cap L \subseteq T_i(g_i) (red points below y_bound)
        pts_red = [(98.0, 66.0), (168.0, 56.0), (236.0, 72.0), (304.0, 60.0), (350.0, 70.0)]
        for (x, y) in pts_red
            draw_segment!(fig, x, y_ax, x, y - 4.0; stroke=green, pen=:normal, dash=:dotted)
            draw_point!(fig, x, y; stroke=:red, fill=:red, size=:normal)
            draw_point!(fig, x, y_ax; stroke=green, fill=green, size=:small)
        end
        draw_label!(fig, 236.0, 16.0, L"\beta \in T \cap H \cap L \subseteq T_i(g_i)"; halign=:center, stroke=green)
    end
end

make_reflection_rank()
