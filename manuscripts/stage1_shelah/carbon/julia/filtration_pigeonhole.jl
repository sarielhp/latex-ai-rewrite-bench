#!/usr/bin/env julia
# Generate figs/filtration_pigeonhole.{ipe,pdf} illustrating Lemma 3.4 and Theorem 3.5.
# Regenerate: julia julia/filtration_pigeonhole.jl

using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings

const DG = ipe_rgb(0.0, 0.55, 0.0)
const PALE_GREEN = ipe_rgb(0.91, 0.98, 0.91)
const PALE_RED = ipe_rgb(1.0, 0.92, 0.92)
const PALE_GRAY = ipe_rgb(0.96, 0.96, 0.96)

function draw_filtration(output_base::String)
    mkpath(dirname(output_base))
    artifacts = open_ipe(
        output_base;
        outputs = (:ipe, :pdf),
        width = 460.0,
        height = 202.0,
        preview = false,
    ) do fig
        add_preamble!(
            fig,
            raw"""
            \usepackage{amsmath,amssymb}
            \newcommand{\cf}{\operatorname{cf}}
            """,
        )

        set_layer!(fig, "geometry")

        # Left panel: cf(delta_*) != cf(chi)
        draw_box!(fig, 8.0, 10.0, 224.0, 192.0; stroke = :darkgray, fill = PALE_GRAY, pen = :normal)

        lx0, lx1 = 44.0, 204.0
        ly0, ly1 = 42.0, 158.0
        ly_eps = 104.0

        # Captured green strip U_{delta_*, varepsilon_*}
        draw_box!(fig, lx0, ly0, lx1, ly_eps; stroke = :none, fill = PALE_GREEN)
        draw_segment!(fig, lx0, ly_eps, lx1, ly_eps; stroke = DG, pen = :heavier, dash = :dashed)

        # Axes and delta_*, chi boundaries
        draw_segment!(fig, lx0, ly0, lx1 + 8.0, ly0; stroke = :black, pen = :heavier, arrow = :pointed)
        draw_segment!(fig, lx0, ly0, lx0, ly1 + 10.0; stroke = :black, pen = :heavier, arrow = :pointed)
        draw_segment!(fig, lx1, ly0, lx1, ly1; stroke = :black, pen = :heavier, dash = :dashed)
        draw_segment!(fig, lx0, ly1, lx1, ly1; stroke = :darkgray, pen = :normal, dash = :dotted)

        # Captured points (alpha, varphi(alpha)) converging to delta_* below varepsilon_*
        green_pts = [
            (58.0, 56.0), (80.0, 86.0), (104.0, 68.0), (126.0, 94.0),
            (148.0, 76.0), (166.0, 90.0), (180.0, 62.0), (191.0, 84.0), (198.0, 96.0),
        ]
        for (px, py) in green_pts
            draw_segment!(fig, px, ly0, px, py; stroke = DG, pen = :normal, dash = :dotted)
            draw_point!(fig, px, py; stroke = DG, fill = DG, size = :normal, shape = :disk)
            draw_segment!(fig, px, ly0 - 3.0, px, ly0 + 3.0; stroke = DG, pen = :heavier)
        end

        # A few points above varepsilon_* staying bounded away from delta_*
        blue_pts = [(68.0, 122.0), (96.0, 138.0), (120.0, 118.0), (142.0, 146.0)]
        for (px, py) in blue_pts
            draw_point!(fig, px, py; stroke = :blue, fill = :white, size = :normal, shape = :fdisk)
        end

        # Right panel: cf(delta_*) = cf(chi)
        draw_box!(fig, 236.0, 10.0, 452.0, 192.0; stroke = :darkgray, fill = PALE_GRAY, pen = :normal)

        rx0, rx1 = 272.0, 432.0
        ry0, ry1 = 42.0, 158.0
        ry_eps = 102.0
        rx_cut = 355.0

        # Bounded capture region below arbitrary varepsilon
        draw_box!(fig, rx0, ry0, rx_cut, ry_eps; stroke = :none, fill = PALE_RED)
        draw_segment!(fig, rx0, ry_eps, rx1, ry_eps; stroke = :blue, pen = :heavier, dash = :dashed)
        draw_segment!(fig, rx_cut, ry0, rx_cut, ry_eps; stroke = :red, pen = :heavier, dash = :dotted)

        # Axes and delta_*, chi boundaries
        draw_segment!(fig, rx0, ry0, rx1 + 8.0, ry0; stroke = :black, pen = :heavier, arrow = :pointed)
        draw_segment!(fig, rx0, ry0, rx0, ry1 + 10.0; stroke = :black, pen = :heavier, arrow = :pointed)
        draw_segment!(fig, rx1, ry0, rx1, ry1; stroke = :black, pen = :heavier, dash = :dashed)
        draw_segment!(fig, rx0, ry1, rx1, ry1; stroke = :darkgray, pen = :normal, dash = :dotted)

        # Diagonal escape curve and points climbing simultaneously to (delta_*, chi)
        draw_segment!(fig, rx0 + 10.0, ry0 + 8.0, rx1 - 4.0, ry1 - 3.0; stroke = :red, pen = :normal, dash = :dashed)
        diag_pts = [
            (288.0, 54.0), (310.0, 70.0), (332.0, 86.0), (350.0, 98.0),
            (372.0, 115.0), (392.0, 129.0), (410.0, 142.0), (424.0, 152.0),
        ]
        for (px, py) in diag_pts
            draw_point!(fig, px, py; stroke = :red, fill = :red, size = :normal, shape = :disk)
        end

        # Gap arrow showing boundedness below delta_*
        draw_segment!(fig, rx_cut + 3.0, ry0 + 12.0, rx1 - 3.0, ry0 + 12.0;
                      stroke = :red, pen = :heavier, arrow = :pointed, rarrow = :pointed)

        set_layer!(fig, "labels")

        # Left labels
        draw_label!(fig, 116.0, 176.0, L"\cf(\delta_*) \neq \cf(\chi) \text{ \textbf{(Captured)}}"; size = :small, halign = :center)
        draw_label!(fig, lx0 - 5.0, ly1, L"\chi"; size = :small, halign = :right)
        draw_label!(fig, lx0 - 5.0, ly_eps, L"\varepsilon_*"; size = :small, stroke = DG, halign = :right)
        draw_label!(fig, lx0, 27.0, L"0"; size = :footnote, halign = :center)
        draw_label!(fig, lx1, 27.0, L"\delta_*"; size = :small, halign = :center)
        draw_label!(fig, 124.0, 22.0, L"B \subseteq U_{\delta_*, \varepsilon_*},\; \sup B = \delta_*"; size = :footnote, stroke = DG, halign = :center)
        draw_label!(fig, 166.0, 134.0, L"(\alpha, \varphi(\alpha))"; size = :footnote, stroke = :blue, halign = :center)

        # Right labels
        draw_label!(fig, 344.0, 176.0, L"\cf(\delta_*) = \cf(\chi) \text{ \textbf{(Diagonal Escape)}}"; size = :small, halign = :center)
        draw_label!(fig, rx0 - 5.0, ry1, L"\chi"; size = :small, halign = :right)
        draw_label!(fig, rx0 - 5.0, ry_eps, L"\varepsilon"; size = :small, stroke = :blue, halign = :right)
        draw_label!(fig, rx0, 27.0, L"0"; size = :footnote, halign = :center)
        draw_label!(fig, rx1, 27.0, L"\delta_*"; size = :small, halign = :center)
        draw_label!(fig, rx_cut, 27.0, L"\sup < \delta_*"; size = :footnote, stroke = :red, halign = :center)
        draw_label!(fig, 394.0, 60.0, L"\text{gap}"; size = :footnote, stroke = :red, halign = :center)
        draw_label!(fig, 348.0, 136.0, L"\varphi(\alpha_\xi) \nearrow \chi"; size = :footnote, stroke = :red, halign = :center)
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
    draw_filtration(output_base)
end
