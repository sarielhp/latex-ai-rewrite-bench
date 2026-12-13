#!/usr/bin/env julia
# Regenerate: julia julia/dichotomy.jl
# Optional first argument: output basename, without extension.

using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings

function draw_dichotomy(output_base::String)
    mkpath(dirname(output_base))
    col_blue = ipe_rgb(0.0, 0.0, 1.0)
    col_red = ipe_rgb(1.0, 0.0, 0.0)
    col_green = ipe_rgb(0.0, 0.6, 0.0)
    col_gray = ipe_rgb(0.45, 0.45, 0.45)

    artifacts = open_ipe(
        output_base;
        outputs = (:ipe, :pdf),
        width = 470.0,
        height = 190.0,
        preview = false,
    ) do fig
        add_layer!(fig, "fills")
        add_layer!(fig, "geometry")
        add_layer!(fig, "markers")
        add_layer!(fig, "labels")

        # ==============================================================
        # Left Panel (Case 1): Club C_delta meets S_gamma[g] unboundedly
        # ==============================================================
        lx0, lx1 = 18.0, 208.0
        ly = 50.0

        set_layer!(fig, "fills")
        # Three local pools u_{zeta_i, chi_gamma} pooled into u_delta
        zetas = [72.0, 128.0, 178.0]
        heights = [78.0, 106.0, 134.0]
        for (zx, hy) in zip(zetas, heights)
            draw_box!(fig, lx0, hy - 8.0, zx, hy + 8.0;
                      stroke = :none, fill = col_green, opacity = "10%")
        end

        set_layer!(fig, "geometry")
        for (zx, hy) in zip(zetas, heights)
            draw_box!(fig, lx0, hy - 8.0, zx, hy + 8.0;
                      stroke = col_green, fill = :none, pen = :normal)
        end
        # Main ordinal axis [0, delta]
        draw_segment!(fig, lx0, ly, lx1, ly; stroke = :black, pen = :heavier)
        draw_segment!(fig, lx0, ly - 4.0, lx0, ly + 4.0; stroke = :black)
        draw_segment!(fig, lx1, ly - 4.0, lx1, ly + 4.0; stroke = :black)
        draw_segment!(fig, lx1, ly, lx1, 152.0; stroke = col_gray, dash = :dashed)

        # Club ticks along C_delta
        for cx in [44.0, 72.0, 100.0, 128.0, 154.0, 178.0, 196.0]
            draw_segment!(fig, cx, ly - 3.0, cx, ly + 3.0; stroke = col_gray, pen = :normal)
        end

        # Vertical guides from zeta_i up to their pools
        for (zx, hy) in zip(zetas, heights)
            draw_segment!(fig, zx, ly + 4.0, zx, hy - 8.0; stroke = col_green, dash = :dotted)
        end

        # Pooled union bar at top
        draw_segment!(fig, lx0, 158.0, lx1, 158.0; stroke = col_blue, pen = :fat)

        set_layer!(fig, "markers")
        for zx in zetas
            draw_point!(fig, zx, ly; stroke = col_green, fill = col_green, size = :normal, shape = :disk)
        end

        set_layer!(fig, "labels")
        draw_label!(fig, lx0, ly - 15.0, L"0"; halign = :center, valign = :bottom)
        draw_label!(fig, lx1, ly - 15.0, L"\delta"; halign = :center, valign = :bottom)
        draw_label!(fig, zetas[1], ly - 15.0, L"\zeta_1"; halign = :center, valign = :bottom, stroke = col_green)
        draw_label!(fig, zetas[2], ly - 15.0, L"\zeta_2"; halign = :center, valign = :bottom, stroke = col_green)
        draw_label!(fig, zetas[3], ly - 15.0, L"\zeta_3"; halign = :center, valign = :bottom, stroke = col_green)
        draw_label!(fig, 0.5 * (lx0 + zetas[1]), heights[1], L"u_{\zeta_1,\chi_\gamma}";
                    halign = :center, valign = :center, stroke = col_green)
        draw_label!(fig, 0.5 * (lx0 + zetas[2]), heights[2], L"u_{\zeta_2,\chi_\gamma}";
                    halign = :center, valign = :center, stroke = col_green)
        draw_label!(fig, 0.5 * (lx0 + zetas[3]), heights[3], L"u_{\zeta_3,\chi_\gamma}";
                    halign = :center, valign = :center, stroke = col_green)
        draw_label!(fig, 0.5 * (lx0 + lx1), 165.0, L"u_\delta = \bigcup_{\zeta \in C_\delta} u_{\zeta,\chi_\gamma}";
                    halign = :center, valign = :bottom, stroke = col_blue)
        draw_label!(fig, 0.5 * (lx0 + lx1), 6.0, L"(a)"; halign = :center, valign = :bottom)

        # ==============================================================
        # Right Panel (Case 2): h : delta -> kappa strictly increasing on club C
        # ==============================================================
        rx0, rx1 = 268.0, 452.0
        ry0, ry1 = 42.0, 166.0
        y_ceil = 98.0

        set_layer!(fig, "fills")
        # Forbidden stationary ceiling band [0, gamma_0]
        draw_box!(fig, rx0, ry0, rx1, y_ceil;
                  stroke = :none, fill = col_red, opacity = "10%")

        set_layer!(fig, "geometry")
        draw_segment!(fig, rx0, ry0, rx1 + 6.0, ry0; stroke = :black, pen = :heavier)
        draw_segment!(fig, rx0, ry0, rx0, ry1 + 6.0; stroke = :black, pen = :heavier)
        draw_segment!(fig, rx1, ry0, rx1, ry1; stroke = col_gray, dash = :dashed)
        draw_segment!(fig, rx0, ry1, rx1, ry1; stroke = col_gray, dash = :dashed)
        # Ceiling line gamma_0
        draw_segment!(fig, rx0, y_ceil, rx1, y_ceil; stroke = col_red, pen = :heavier, dash = :dashed)

        # Strictly increasing sequence (beta_i, h(beta_i)) for beta_i in club C
        climb_pts = [
            (288.0, 56.0),
            (312.0, 74.0),
            (336.0, 92.0),
            (360.0, 110.0),
            (384.0, 126.0),
            (410.0, 142.0),
            (436.0, 156.0),
        ]
        for i in 1:(length(climb_pts) - 1)
            x_a, y_a = climb_pts[i]
            x_b, y_b = climb_pts[i + 1]
            draw_segment!(fig, x_a, y_a, x_b, y_b; stroke = col_blue, pen = :heavier)
        end
        for (px, _) in climb_pts
            draw_segment!(fig, px, ry0 - 3.0, px, ry0 + 3.0; stroke = col_blue, pen = :heavier)
        end

        set_layer!(fig, "markers")
        for (px, py) in climb_pts
            draw_point!(fig, px, py; stroke = col_blue, fill = col_blue, size = :normal, shape = :disk)
        end

        set_layer!(fig, "labels")
        draw_label!(fig, rx0 - 6.0, ry0 - 4.0, L"0"; halign = :right, valign = :top)
        draw_label!(fig, rx1, ry0 - 15.0, L"\delta"; halign = :center, valign = :bottom)
        draw_label!(fig, rx0 - 7.0, ry1, L"\kappa"; halign = :right, valign = :center)
        draw_label!(fig, rx0 - 7.0, y_ceil, L"\gamma_0"; halign = :right, valign = :center, stroke = col_red)
        draw_label!(fig, 360.0, ry0 - 15.0, L"C \subseteq \delta"; halign = :center, valign = :bottom, stroke = col_blue)
        draw_label!(fig, 370.0, 138.0, L"h \restriction C"; halign = :right, valign = :bottom, stroke = col_blue)
        draw_label!(fig, 0.5 * (rx0 + rx1), 6.0, L"(b)"; halign = :center, valign = :bottom)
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
    draw_dichotomy(output_base)
end
