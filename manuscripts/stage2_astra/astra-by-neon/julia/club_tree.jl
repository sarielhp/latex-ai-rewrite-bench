# Regenerate with: julia julia/club_tree.jl (from 01/)
using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings

function make_club_tree()
    stem = joinpath(@__DIR__, "..", "figs", "club_tree")
    mkpath(dirname(stem))
    open_ipe(stem; outputs=(:ipe, :pdf), width=440.0, height=130.0, preview=false) do fig
        green = ipe_rgb(0.0, 0.6, 0.0)
        y_ax = 44.0

        # Main ordinal axis up to \delta
        draw_segment!(fig, 24.0, y_ax, 396.0, y_ax; stroke=:black, pen=:heavier)
        draw_segment!(fig, 396.0, y_ax - 7.0, 396.0, y_ax + 7.0; stroke=:black, pen=:heavier)
        draw_label!(fig, 396.0, 22.0, L"\delta"; halign=:center)

        # Three disjoint blocks [x_{a_j(r)}, x_{a_j(r)} + \mu_j) and bounds B_{a_j(r)}
        blocks = [
            (40.0,  106.0, 128.0, L"x_{a_j(0)}", L"B_{a_j(0)}", 66.0),
            (154.0, 220.0, 242.0, L"x_{a_j(1)}", L"B_{a_j(1)}", 196.0),
            (272.0, 338.0, 358.0, L"x_{a_j(t)}", L"B_{a_j(t)}", 304.0),
        ]
        for (x0, x1, xb, lbl_x, lbl_b, bit_x) in blocks
            # Block box (translucent fill + crisp outline)
            draw_box!(fig, x0, y_ax, x1, y_ax + 34.0; stroke=:none, fill=:blue, opacity="10%")
            draw_box!(fig, x0, y_ax, x1, y_ax + 34.0; stroke=:blue, fill=:none, pen=:normal)
            draw_point!(fig, x0, y_ax; stroke=:black, fill=:black, size=:small)
            draw_label!(fig, x0, 22.0, lbl_x; halign=:center)

            # Active bit u(r) inside block
            draw_segment!(fig, bit_x, y_ax, bit_x, y_ax + 34.0; stroke=:red, pen=:heavier)
            draw_point!(fig, bit_x, y_ax + 34.0; stroke=:red, fill=:red, size=:small)

            # Saved bound B_{a_j(r)}
            draw_segment!(fig, xb, y_ax - 6.0, xb, y_ax + 44.0; stroke=green, pen=:normal, dash=:dashed)
            draw_label!(fig, xb, 100.0, lbl_b; halign=:center, stroke=green)
        end

        draw_label!(fig, 256.0, 62.0, L"\cdots"; halign=:center)
        draw_label!(fig, 376.0, 62.0, L"\cdots"; halign=:center)

        # Label block width and all three bit positions cleanly
        draw_label!(fig, 66.0, 92.0, L"u(0)"; halign=:center, stroke=:red)
        draw_label!(fig, 90.0, 61.0, L"\mu_j"; halign=:center, valign=:center, stroke=:blue)
        draw_label!(fig, 196.0, 92.0, L"u(1)"; halign=:center, stroke=:red)
        draw_label!(fig, 304.0, 92.0, L"u(t)"; halign=:center, stroke=:red)
        draw_label!(fig, 200.0, 118.0, L"x_{a_j(r+1)} > B_{a_j(r)} > x_{a_j(r)} + \mu_j"; halign=:center, stroke=green)
    end
end

make_club_tree()
