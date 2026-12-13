#!/usr/bin/env julia
# Regenerate: julia julia/cofinality_trap.jl
# Optional first argument: output basename, without extension.

using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings

function draw_cofinality_trap(output_base::String)
    mkpath(dirname(output_base))
    col_blue = ipe_rgb(0.0, 0.0, 1.0)
    col_red = ipe_rgb(1.0, 0.0, 0.0)
    col_gray = ipe_rgb(0.45, 0.45, 0.45)

    artifacts = open_ipe(
        output_base;
        outputs = (:ipe, :pdf),
        width = 415.0,
        height = 190.0,
        preview = false,
    ) do fig
        add_layer!(fig, "fills")
        add_layer!(fig, "geometry")
        add_layer!(fig, "markers")
        add_layer!(fig, "labels")

        x0, x1 = 54.0, 342.0
        y0, y1 = 36.0, 166.0
        y_cut = 114.0

        # Shaded trapped band [0, eps(*))
        set_layer!(fig, "fills")
        draw_box!(fig, x0, y0, x1, y_cut;
                  stroke = :none, fill = col_blue, opacity = "10%")

        # Axes and outer rectangle [0, delta_*) x [0, chi)
        set_layer!(fig, "geometry")
        draw_segment!(fig, x0, y0, x1 + 8.0, y0; stroke = :black, pen = :heavier)
        draw_segment!(fig, x0, y0, x0, y1 + 8.0; stroke = :black, pen = :heavier)
        draw_segment!(fig, x1, y0, x1, y1; stroke = col_gray, pen = :normal, dash = :dashed)
        draw_segment!(fig, x0, y1, x1, y1; stroke = col_gray, pen = :normal, dash = :dashed)

        # Cutoff horizontal line eps(*)
        draw_segment!(fig, x0, y_cut, x1, y_cut; stroke = col_blue, pen = :heavier)

        # Representative points (alpha, eps_{delta_*, alpha})
        # Blue disks: points in B (below eps(*)), unbounded toward delta_*
        pts_B = [
            (74.0, 56.0),
            (110.0, 82.0),
            (144.0, 68.0),
            (186.0, 84.0),
            (228.0, 72.0),
            (266.0, 100.0),
            (298.0, 82.0),
            (320.0, 94.0),
            (334.0, 64.0),
        ]
        # Red open circles: points outside B (above eps(*))
        pts_out = [
            (92.0, 136.0),
            (164.0, 150.0),
            (208.0, 130.0),
            (250.0, 152.0),
            (286.0, 138.0),
        ]

        # Highlight one representative alpha in B with vertical dashed guide
        rep_x, rep_y = pts_B[4]
        draw_segment!(fig, rep_x, y0, rep_x, rep_y - 5.0;
                      stroke = col_blue, pen = :normal, dash = :dotted)

        # Small ticks on horizontal axis for B
        for (px, _) in pts_B
            draw_segment!(fig, px, y0 - 3.0, px, y0 + 3.0; stroke = col_blue, pen = :heavier)
        end

        set_layer!(fig, "markers")
        for (px, py) in pts_B
            draw_point!(fig, px, py; stroke = col_blue, fill = col_blue, size = :normal, shape = :disk)
        end
        for (px, py) in pts_out
            draw_point!(fig, px, py; stroke = col_red, fill = :white, size = :normal, shape = :fdisk)
        end

        set_layer!(fig, "labels")
        draw_label!(fig, x0 - 6.0, y0 - 4.0, L"0"; halign = :right, valign = :top)
        draw_label!(fig, x1, y0 - 14.0, L"\delta_*"; halign = :center, valign = :bottom)
        draw_label!(fig, x0 - 8.0, y1, L"\chi"; halign = :right, valign = :center)
        draw_label!(fig, x0 - 8.0, y_cut, L"\varepsilon(*)"; halign = :right, valign = :center, stroke = col_blue)
        draw_label!(fig, rep_x, y0 - 14.0, L"\alpha \in B"; halign = :center, valign = :bottom, stroke = col_blue)
        draw_label!(fig, rep_x + 4.0, rep_y + 8.0, L"(\alpha, \varepsilon_{\delta_*,\alpha})";
                    halign = :left, valign = :bottom, stroke = col_blue)
        draw_label!(fig, x1 + 8.0, 74.0, L"u_{\delta_*,\varepsilon(*)}";
                    halign = :left, valign = :center, stroke = col_blue)
    end

    for path in (artifacts.ipe, artifacts.pdf)
        isfile(path) && filesize(path) > 0 || error("Missing figure artifact: $path")
        println(path)
    end
end

if abspath(PROGRAM_FILE) == @__FILE__
    paper_root = normpath(joinpath(@__DIR__, ".."))
    stem = splitext(basename(@__FILE__))[1]
    output_base = isempty(ARGS) ? joinpath(paper_root, "figs", stem) : abspath(ARGS[1])
    draw_cofinality_trap(output_base)
end
