#!/usr/bin/env julia
# Regenerate: julia julia/bootstrapping.jl
# Optional first argument: output basename, without extension.

using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings

function draw_bootstrapping(output_base::String)
    mkpath(dirname(output_base))
    col_blue = ipe_rgb(0.0, 0.0, 1.0)
    col_red = ipe_rgb(1.0, 0.0, 0.0)
    col_green = ipe_rgb(0.0, 0.6, 0.0)
    col_gray = ipe_rgb(0.45, 0.45, 0.45)

    artifacts = open_ipe(
        output_base;
        outputs = (:ipe, :pdf),
        width = 470.0,
        height = 195.0,
        preview = false,
    ) do fig
        add_layer!(fig, "fills")
        add_layer!(fig, "geometry")
        add_layer!(fig, "markers")
        add_layer!(fig, "labels")

        # ==============================================================
        # Left Panel: Nested surviving sets v^0_delta > v^1_delta > ... > v^eps_delta
        # ==============================================================
        set_layer!(fig, "fills")
        draw_box!(fig, 12.0, 22.0, 198.0, 170.0;
                  stroke = :none, fill = col_blue, opacity = "10%")
        draw_box!(fig, 28.0, 34.0, 184.0, 144.0;
                  stroke = :none, fill = col_blue, opacity = "10%")
        draw_box!(fig, 46.0, 46.0, 170.0, 118.0;
                  stroke = :none, fill = col_blue, opacity = "10%")
        draw_box!(fig, 68.0, 58.0, 156.0, 92.0;
                  stroke = :none, fill = col_green, opacity = "20%")

        set_layer!(fig, "geometry")
        draw_box!(fig, 12.0, 22.0, 198.0, 170.0;
                  stroke = :black, fill = :none, pen = :heavier)
        draw_box!(fig, 28.0, 34.0, 184.0, 144.0;
                  stroke = col_blue, fill = :none, pen = :normal)
        draw_box!(fig, 46.0, 46.0, 170.0, 118.0;
                  stroke = col_blue, fill = :none, pen = :normal, dash = :dashed)
        draw_box!(fig, 68.0, 58.0, 156.0, 92.0;
                  stroke = col_green, fill = :none, pen = :heavier)

        # Eliminated pairs in outer shells
        set_layer!(fig, "markers")
        pruned_shell0 = [(32.0, 157.0), (68.0, 157.0), (174.0, 157.0)]
        for (x, y) in pruned_shell0
            draw_point!(fig, x, y; stroke = col_red, fill = col_red, size = :normal, shape = :cross)
        end
        pruned_shell1 = [(52.0, 131.0), (154.0, 131.0)]
        for (x, y) in pruned_shell1
            draw_point!(fig, x, y; stroke = col_red, fill = col_red, size = :normal, shape = :cross)
        end
        # Surviving pairs inside v^eps_delta
        for (x, y) in [(84.0, 78.0), (112.0, 82.0), (140.0, 76.0)]
            draw_point!(fig, x, y; stroke = col_green, fill = col_green, size = :normal, shape = :disk)
        end

        set_layer!(fig, "labels")
        draw_label!(fig, 105.0, 176.0, L"v^0_\delta = P_\delta"; halign = :center, valign = :bottom)
        draw_label!(fig, 106.0, 148.0, L"v^1_\delta"; halign = :center, valign = :bottom, stroke = col_blue)
        draw_label!(fig, 108.0, 104.0, L"\vdots"; halign = :center, valign = :center, stroke = col_blue)
        draw_label!(fig, 112.0, 61.0, L"v^\varepsilon_\delta"; halign = :center, valign = :bottom, stroke = col_green)
        draw_label!(fig, 105.0, 6.0, L"(a)"; halign = :center, valign = :bottom)

        # ==============================================================
        # Right Panel: Three cases for F_delta at halting stage eps
        # ==============================================================
        rx0, rx1 = 248.0, 448.0

        # --- Top strip: S^*_1 (incompatible functions f', f'') ---
        y1 = 148.0
        set_layer!(fig, "geometry")
        draw_segment!(fig, rx0, y1, rx1, y1; stroke = col_gray, pen = :normal)
        draw_segment!(fig, rx0, y1 - 3.0, rx0, y1 + 3.0; stroke = :black)
        draw_segment!(fig, rx1, y1 - 3.0, rx1, y1 + 3.0; stroke = :black)
        # f' (blue) and f'' (red) diverging at gamma
        x_gam = 318.0
        draw_segment!(fig, rx0, y1 + 12.0, x_gam, y1 + 12.0; stroke = col_blue, pen = :heavier)
        draw_segment!(fig, x_gam, y1 + 12.0, 368.0, y1 + 26.0; stroke = col_blue, pen = :heavier)
        draw_segment!(fig, rx0, y1 + 9.0, x_gam, y1 + 9.0; stroke = col_red, pen = :heavier, dash = :dashed)
        draw_segment!(fig, x_gam, y1 + 9.0, 398.0, y1 + 7.0; stroke = col_red, pen = :heavier, dash = :dashed)
        draw_segment!(fig, x_gam, y1, x_gam, y1 + 27.0; stroke = col_red, dash = :dotted)

        set_layer!(fig, "markers")
        draw_point!(fig, x_gam, y1 + 12.0; stroke = col_blue, fill = col_blue, size = :small, shape = :disk)
        draw_point!(fig, x_gam, y1 + 9.0; stroke = col_red, fill = col_red, size = :small, shape = :square)

        set_layer!(fig, "labels")
        draw_label!(fig, rx0 - 8.0, y1 + 10.0, L"S^*_1"; halign = :right, valign = :center, stroke = col_red)
        draw_label!(fig, x_gam, y1 - 12.0, L"\gamma"; halign = :center, valign = :bottom, stroke = col_red)
        draw_label!(fig, 374.0, y1 + 26.0, L"f'"; halign = :left, valign = :center, stroke = col_blue)
        draw_label!(fig, 404.0, y1 + 8.0, L"f''"; halign = :left, valign = :center, stroke = col_red)

        # --- Middle strip: S^*_2 (compatible, bounded domain < delta) ---
        y2 = 90.0
        x_sup = 372.0
        set_layer!(fig, "fills")
        draw_box!(fig, x_sup, y2 - 4.0, rx1, y2 + 22.0;
                  stroke = :none, fill = col_red, opacity = "10%")
        set_layer!(fig, "geometry")
        draw_segment!(fig, rx0, y2, rx1, y2; stroke = col_gray, pen = :normal)
        draw_segment!(fig, rx0, y2 - 3.0, rx0, y2 + 3.0; stroke = :black)
        draw_segment!(fig, rx1, y2 - 3.0, rx1, y2 + 3.0; stroke = :black)
        draw_segment!(fig, x_sup, y2 - 4.0, x_sup, y2 + 22.0; stroke = col_red, dash = :dashed)
        # Compatible segments stopping at x_sup
        draw_segment!(fig, rx0, y2 + 12.0, 295.0, y2 + 12.0; stroke = col_blue, pen = :heavier)
        draw_segment!(fig, rx0, y2 + 15.0, 336.0, y2 + 15.0; stroke = col_blue, pen = :normal)
        draw_segment!(fig, rx0, y2 + 18.0, x_sup, y2 + 18.0; stroke = col_blue, pen = :normal)

        set_layer!(fig, "labels")
        draw_label!(fig, rx0 - 8.0, y2 + 8.0, L"S^*_2"; halign = :right, valign = :center)
        draw_label!(fig, x_sup, y2 - 13.0, L"\sup < \delta"; halign = :center, valign = :bottom, stroke = col_red)

        # --- Bottom strip: S^*_3 (compatible, unbounded -> glued into g^*_delta) ---
        y3 = 32.0
        set_layer!(fig, "geometry")
        draw_segment!(fig, rx0, y3, rx1, y3; stroke = col_gray, pen = :normal)
        draw_segment!(fig, rx0, y3 - 3.0, rx0, y3 + 3.0; stroke = :black)
        draw_segment!(fig, rx1, y3 - 3.0, rx1, y3 + 3.0; stroke = :black)
        # Growing compatible partial segments
        for (i, xe) in enumerate([292.0, 335.0, 384.0, 424.0, 444.0])
            draw_segment!(fig, rx0, y3 + 5.0 + 2.5 * i, xe, y3 + 5.0 + 2.5 * i;
                          stroke = col_blue, pen = :normal)
        end
        # Glued function g^*_delta on top
        draw_segment!(fig, rx0, y3 + 22.0, rx1, y3 + 22.0; stroke = col_green, pen = :fat)

        set_layer!(fig, "labels")
        draw_label!(fig, rx0 - 8.0, y3 + 10.0, L"S^*_3"; halign = :right, valign = :center, stroke = col_green)
        draw_label!(fig, 348.0, y3 + 26.0, L"g^*_\delta = \bigcup \mathcal{F}_\delta";
                    halign = :center, valign = :bottom, stroke = col_green)
        draw_label!(fig, rx0, y3 - 13.0, L"0"; halign = :center, valign = :bottom)
        draw_label!(fig, rx1, y3 - 13.0, L"\delta"; halign = :center, valign = :bottom)
        draw_label!(fig, 348.0, 6.0, L"(b)"; halign = :center, valign = :bottom)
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
    draw_bootstrapping(output_base)
end
