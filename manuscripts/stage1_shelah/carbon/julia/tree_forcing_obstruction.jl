#!/usr/bin/env julia
# Generate figs/tree_forcing_obstruction.{ipe,pdf} illustrating the Cohen-Forcing Tree Obstruction.
# Regenerate: julia julia/tree_forcing_obstruction.jl

using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings

const DG = ipe_rgb(0.0, 0.55, 0.0)
const PALE_BLUE = ipe_rgb(0.92, 0.95, 1.0)
const PALE_GREEN = ipe_rgb(0.91, 0.98, 0.91)
const PALE_RED = ipe_rgb(1.0, 0.92, 0.92)
const PALE_GRAY = ipe_rgb(0.96, 0.96, 0.96)

function draw_tree_forcing(output_base::String)
    mkpath(dirname(output_base))
    artifacts = open_ipe(
        output_base;
        outputs = (:ipe, :pdf),
        width = 460.0,
        height = 212.0,
        preview = false,
    ) do fig
        add_preamble!(
            fig,
            raw"""
            \usepackage{amsmath,amssymb}
            \newcommand{\cf}{\operatorname{cf}}
            \newcommand{\cA}{\mathcal{A}}
            \newcommand{\cT}{\mathcal{T}}
            \newcommand{\bbQ}{\mathbb{Q}}
            \newcommand{\forces}{\Vdash}
            """,
        )

        set_layer!(fig, "geometry")

        # Left Panel: Elementary submodel M_delta (M_delta cap lambda = delta) containing T_{<kappa}
        draw_box!(fig, 8.0, 12.0, 206.0, 164.0; stroke = :blue, fill = PALE_BLUE, pen = :heavier)
        draw_segment!(fig, 8.0, 164.0, 206.0, 164.0; stroke = :red, pen = :heavier, dash = :dashed)

        # Tree nodes inside M_delta
        root = Point(107.0, 30.0)
        lvl1 = [Point(56.0, 72.0), Point(107.0, 72.0), Point(158.0, 72.0)]
        lvl2 = [
            Point(34.0, 118.0), Point(74.0, 118.0),
            Point(95.0, 118.0), Point(121.0, 118.0),
            Point(144.0, 118.0), Point(176.0, 118.0),
        ]
        tops = [
            Point(26.0, 178.0), Point(52.0, 178.0), Point(82.0, 178.0),
            Point(110.0, 178.0), Point(142.0, 178.0), Point(182.0, 178.0),
        ]

        for p1 in lvl1
            draw_segment!(fig, root, p1; stroke = :blue, pen = :heavier)
        end
        draw_segment!(fig, lvl1[1], lvl2[1]; stroke = :blue, pen = :heavier)
        draw_segment!(fig, lvl1[1], lvl2[2]; stroke = :red, pen = :heavier)
        draw_segment!(fig, lvl1[2], lvl2[3]; stroke = :blue, pen = :normal)
        draw_segment!(fig, lvl1[2], lvl2[4]; stroke = :blue, pen = :normal)
        draw_segment!(fig, lvl1[3], lvl2[5]; stroke = :blue, pen = :normal)
        draw_segment!(fig, lvl1[3], lvl2[6]; stroke = :blue, pen = :normal)

        # Cofinal branches crossing height kappa = cf(delta) out of M_delta
        branch_pairs = [(lvl2[1], tops[1]), (lvl2[1], tops[2]), (lvl2[2], tops[3]),
                        (lvl2[3], tops[4]), (lvl2[4], tops[5]), (lvl2[6], tops[6])]
        for (k, (p_low, p_hi)) in enumerate(branch_pairs)
            col = (k == 2 || k == 3) ? :red : DG
            draw_segment!(fig, p_low, p_hi; stroke = col, pen = :heavier, dash = :dashed, arrow = :pointed)
        end

        draw_point!(fig, root; stroke = :black, fill = :black, size = :normal, shape = :disk)
        for p in vcat(lvl1, lvl2)
            draw_point!(fig, p; stroke = :blue, fill = :white, size = :normal, shape = :fdisk)
        end

        # Bridge arrow from cofinal branches to decided traces on [0, delta)
        draw_segment!(fig, 194.0, 182.0, 226.0, 148.0; stroke = :red, pen = :fat, arrow = :pointed)

        # Right Panel: Decided traces X_{b_1} != X_{b_2} on coordinate xi_* and club hits in dot{C}
        draw_box!(fig, 228.0, 12.0, 452.0, 196.0; stroke = :darkgray, fill = PALE_GRAY, pen = :normal)

        rx0 = 250.0
        r_bt = 296.0
        r_n1 = 330.0
        r_n2 = 366.0
        r_gam = 392.0
        rxd = 432.0

        draw_segment!(fig, rxd, 54.0, rxd, 166.0; stroke = :black, pen = :heavier, dash = :dashed)
        draw_segment!(fig, r_bt, 68.0, r_bt, 158.0; stroke = :darkgray, pen = :normal, dash = :dotted)
        draw_segment!(fig, r_n1, 68.0, r_n1, 90.0; stroke = :red, pen = :normal, dash = :dotted)
        draw_segment!(fig, r_n2, 68.0, r_n2, 90.0; stroke = :red, pen = :normal, dash = :dotted)

        # Track b_1 (y = 140)
        yb1 = 140.0
        draw_segment!(fig, rx0, yb1, r_bt, yb1; stroke = :blue, pen = :ultrafat)
        draw_segment!(fig, r_bt, yb1, rxd, yb1; stroke = :red, pen = :heavier)
        draw_point!(fig, r_n1, yb1; stroke = :red, fill = :red, size = :large, shape = :disk)
        draw_point!(fig, r_gam, yb1; stroke = DG, fill = DG, size = :normal, shape = :square)

        # Track b_2 (y = 96)
        yb2 = 96.0
        draw_segment!(fig, rx0, yb2, r_bt, yb2; stroke = :blue, pen = :ultrafat)
        draw_segment!(fig, r_bt, yb2, rxd, yb2; stroke = :red, pen = :heavier)
        draw_point!(fig, r_n1, yb2; stroke = :red, fill = :white, size = :large, shape = :fdisk)
        draw_point!(fig, r_n2, yb2; stroke = :red, fill = :red, size = :large, shape = :disk)
        draw_point!(fig, r_gam + 10.0, yb2; stroke = DG, fill = DG, size = :normal, shape = :square)

        # Vertical comparison line at beta_t + nu_1 showing 1 != 0
        draw_segment!(fig, r_n1, yb2 + 6.0, r_n1, yb1 - 6.0; stroke = :red, pen = :normal, dash = :dashed)

        # Cofinal club witnesses converging to delta
        for cx in (410.0, 419.0, 426.0)
            draw_point!(fig, cx, yb1; stroke = DG, fill = DG, size = :small, shape = :square)
            draw_point!(fig, cx, yb2; stroke = DG, fill = DG, size = :small, shape = :square)
        end

        # Bottom contradiction box
        draw_box!(fig, 236.0, 18.0, 444.0, 48.0; stroke = DG, fill = PALE_GREEN, pen = :heavier)

        set_layer!(fig, "labels")

        # Left labels (all placed in clear open regions with zero crossing lines)
        draw_label!(fig, 107.0, 193.0, L"q_b = \bigcup_{i < \kappa} q_{b \upharpoonright i} \;\; (|\cT_\kappa| > |\cA_\delta|)"; size = :small, stroke = DG, halign = :center)
        draw_label!(fig, 14.0, 146.0, L"M_\delta"; size = :small, stroke = :blue, halign = :left)
        draw_label!(fig, 200.0, 40.0, L"\cT_{<\kappa} \hookrightarrow \bbQ_Y \cap M_\delta"; size = :footnote, stroke = :blue, halign = :right)
        draw_label!(fig, 54.0, 96.0, L"\perp"; size = :small, stroke = :red, halign = :center)
        draw_label!(fig, 107.0, 17.0, L"q_\emptyset = p_0 \;\; (M_\delta \cap \lambda = \delta)"; size = :footnote, halign = :center)

        # Right labels
        draw_label!(fig, 340.0, 180.0, L"\text{\textbf{Forced }} \delta\text{\textbf{-Traces }} X_b = \dot{A}_{\xi_*} \cap \delta"; size = :small, halign = :center)
        draw_label!(fig, 273.0, 148.0, L"q_t"; size = :footnote, stroke = :blue, halign = :center)
        draw_label!(fig, rx0 - 3.0, yb1 - 3.0, L"X_{b_1}"; size = :small, stroke = :red, halign = :right)
        draw_label!(fig, rx0 - 3.0, yb2 - 3.0, L"X_{b_2}"; size = :small, stroke = :red, halign = :right)
        draw_label!(fig, r_n1, 151.0, L"1"; size = :footnote, stroke = :red, halign = :center)
        draw_label!(fig, r_n1 + 7.0, 104.0, L"0"; size = :footnote, stroke = :red, halign = :left)
        draw_label!(fig, r_n2, 107.0, L"1"; size = :footnote, stroke = :red, halign = :center)
        draw_label!(fig, r_bt, 58.0, L"\beta_t"; size = :footnote, halign = :center)
        draw_label!(fig, r_n1, 58.0, L"\beta_t{+}\nu_1"; size = :tiny, stroke = :red, halign = :center)
        draw_label!(fig, r_n2, 58.0, L"\beta_t{+}\nu_2"; size = :tiny, stroke = :red, halign = :center)
        draw_label!(fig, 406.0, 116.0, L"\gamma \in \dot{C}"; size = :footnote, stroke = DG, halign = :center)
        draw_label!(fig, rxd + 3.0, 116.0, L"\delta"; size = :small, halign = :left)
        draw_label!(fig, 340.0, 29.0, L"\exists b_* \in \cT_\kappa:\; q_{b_*} \forces \delta \in \dot{C} \;\land\; X_{b_*} \notin \cA_\delta"; size = :footnote, stroke = DG, halign = :center)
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
    draw_tree_forcing(output_base)
end
