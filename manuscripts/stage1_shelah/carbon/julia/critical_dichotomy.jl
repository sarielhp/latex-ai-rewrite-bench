#!/usr/bin/env julia
# Generate figs/critical_dichotomy.{ipe,pdf} illustrating the Critical-Cofinality Filter Dichotomy.
# Regenerate: julia julia/critical_dichotomy.jl

using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings

const DG = ipe_rgb(0.0, 0.55, 0.0)
const PALE_BLUE = ipe_rgb(0.92, 0.95, 1.0)
const PALE_GREEN = ipe_rgb(0.91, 0.98, 0.91)
const PALE_RED = ipe_rgb(1.0, 0.92, 0.92)
const PALE_GRAY = ipe_rgb(0.96, 0.96, 0.96)

function draw_critical_dichotomy(output_base::String)
    mkpath(dirname(output_base))
    artifacts = open_ipe(
        output_base;
        outputs = (:ipe, :pdf),
        width = 460.0,
        height = 216.0,
        preview = false,
    ) do fig
        add_preamble!(
            fig,
            raw"""
            \usepackage{amsmath,amssymb}
            \newcommand{\cf}{\operatorname{cf}}
            \newcommand{\otp}{\operatorname{otp}}
            \newcommand{\acc}{\operatorname{acc}}
            \newcommand{\SNR}{\operatorname{SNR}}
            """,
        )

        set_layer!(fig, "geometry")

        # Top shared box: Club C_delta subseteq delta of order type kappa = cf(chi) < chi
        draw_box!(fig, 8.0, 152.0, 452.0, 208.0; stroke = :blue, fill = PALE_BLUE, pen = :heavier)

        tx0, tx1, ty = 36.0, 412.0, 172.0
        draw_segment!(fig, tx0, ty, tx1, ty; stroke = :black, pen = :heavier)
        draw_segment!(fig, tx0, ty - 5.0, tx0, ty + 5.0; stroke = :black, pen = :heavier)
        draw_segment!(fig, tx1, ty - 6.0, tx1, ty + 6.0; stroke = :black, pen = :fat)

        # Clusters of C_delta ticks converging to accumulation points zeta_1, zeta_2, zeta_3 in acc(C_delta)
        acc_xs = [135.0, 245.0, 345.0]
        for zx in acc_xs
            for d in (-36.0, -22.0, -12.0, -5.0)
                draw_segment!(fig, zx + d, ty - 3.5, zx + d, ty + 3.5; stroke = :darkgray, pen = :normal)
            end
            draw_point!(fig, zx, ty; stroke = :blue, fill = :blue, size = :normal, shape = :disk)
        end
        for d in (-32.0, -18.0, -8.0)
            draw_segment!(fig, tx1 + d, ty - 3.5, tx1 + d, ty + 3.5; stroke = :darkgray, pen = :normal)
        end

        # Branching arrows into Case 1 (left) and Case 2 (right)
        draw_segment!(fig, 155.0, 151.0, 120.0, 134.0; stroke = DG, pen = :fat, arrow = :pointed)
        draw_segment!(fig, 305.0, 151.0, 340.0, 134.0; stroke = :red, pen = :fat, arrow = :pointed)

        # Bottom-Left Panel: Case 1 (Stationary Reflection at scale chi_gamma)
        draw_box!(fig, 8.0, 10.0, 224.0, 132.0; stroke = DG, fill = PALE_GREEN, pen = :heavier)
        lx0, lx1, ly = 24.0, 198.0, 74.0
        draw_segment!(fig, lx0, ly, lx1, ly; stroke = :black, pen = :heavier)
        draw_segment!(fig, lx1, ly - 6.0, lx1, ly + 6.0; stroke = :black, pen = :fat)

        hit_xs = [74.0, 130.0, 180.0]
        for hx in hit_xs
            draw_box!(fig, hx - 26.0, ly - 9.0, hx, ly + 9.0; stroke = DG, fill = :white, pen = :normal)
            draw_point!(fig, hx, ly; stroke = DG, fill = DG, size = :normal, shape = :disk)
            draw_segment!(fig, hx - 13.0, ly - 10.0, 115.0, 43.0; stroke = DG, pen = :normal, arrow = :pointed)
        end
        draw_box!(fig, 26.0, 18.0, 206.0, 42.0; stroke = DG, fill = :white, pen = :heavier)

        # Bottom-Right Panel: Case 2 (Non-Reflection for all gamma < kappa -> SNR)
        draw_box!(fig, 236.0, 10.0, 452.0, 132.0; stroke = :red, fill = PALE_RED, pen = :heavier)
        rx0, rx1 = 268.0, 420.0
        ry0, ry1 = 46.0, 104.0
        draw_segment!(fig, rx0, ry0, rx1 + 7.0, ry0; stroke = :black, pen = :heavier, arrow = :pointed)
        draw_segment!(fig, rx0, ry0, rx0, ry1 + 6.0; stroke = :black, pen = :heavier, arrow = :pointed)
        draw_segment!(fig, rx1, ry0, rx1, ry1; stroke = :black, pen = :heavier, dash = :dashed)

        # Strictly increasing staircase h(zeta) along subclub tilde{C}_delta
        h_pts = [(290.0, 54.0), (322.0, 66.0), (354.0, 78.0), (385.0, 90.0), (410.0, 100.0)]
        for k in 1:(length(h_pts) - 1)
            draw_segment!(fig, h_pts[k][1], h_pts[k][2], h_pts[k + 1][1], h_pts[k + 1][2];
                          stroke = :red, pen = :heavier)
        end
        for (px, py) in h_pts
            draw_point!(fig, px, py; stroke = :red, fill = :red, size = :normal, shape = :disk)
        end
        draw_box!(fig, 252.0, 15.0, 438.0, 34.0; stroke = :red, fill = :white, pen = :heavier)

        set_layer!(fig, "labels")

        # Top shared labels
        draw_label!(fig, 230.0, 193.0,
                    L"C_\delta \subseteq \delta \;\; (\otp(C_\delta) = \kappa = \cf(\chi) < \chi):\quad \zeta \in \acc(C_\delta) \implies \cf(\zeta) < \kappa";
                    size = :small, halign = :center)
        draw_label!(fig, tx0, 157.0, L"0"; size = :footnote, halign = :center)
        draw_label!(fig, 135.0, 157.0, L"\zeta_1"; size = :footnote, stroke = :blue, halign = :center)
        draw_label!(fig, 245.0, 157.0, L"\zeta_2"; size = :footnote, stroke = :blue, halign = :center)
        draw_label!(fig, 345.0, 157.0, L"\zeta_3"; size = :footnote, stroke = :blue, halign = :center)
        draw_label!(fig, tx1 + 4.0, 168.0, L"\delta \in S^\lambda_\kappa"; size = :small, halign = :left)

        # Case 1 labels
        draw_label!(fig, 116.0, 117.0, L"\text{\textbf{Case 1: }} \exists \gamma < \kappa,\; \forall g,\; R_\gamma[g] \in D^+"; size = :small, stroke = DG, halign = :center)
        draw_label!(fig, 116.0, 91.0, L"\zeta \in S_\gamma[g] \cap C_\delta \text{ cofinal in } \delta"; size = :footnote, halign = :center)
        draw_label!(fig, 117.0, 71.0, L"U_{\zeta,\chi_\gamma}"; size = :tiny, stroke = DG, halign = :center)
        draw_label!(fig, lx1 + 4.0, ly - 3.0, L"\delta"; size = :small, halign = :left)
        draw_label!(fig, 116.0, 26.0, L"|U'_\delta| \leq \chi_\gamma < \chi \implies \diamondsuit_D"; size = :small, stroke = DG, halign = :center)

        # Case 2 labels
        draw_label!(fig, 344.0, 117.0, L"\text{\textbf{Case 2: }} \forall \gamma < \kappa,\; R_\gamma[g_\gamma] \notin D^+"; size = :small, stroke = :red, halign = :center)
        draw_label!(fig, rx0 - 5.0, ry1, L"\kappa"; size = :small, halign = :right)
        draw_label!(fig, rx1 + 11.0, ry0 - 3.0, L"\delta"; size = :small, halign = :left)
        draw_label!(fig, 340.0, 93.0, L"h(\zeta) \nearrow \kappa \text{ on club}"; size = :footnote, stroke = :red, halign = :center)
        draw_label!(fig, 345.0, 21.0, L"E^* \in D \implies \SNR(\lambda, E^*, \kappa)"; size = :small, stroke = :red, halign = :center)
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
    draw_critical_dichotomy(output_base)
end
