#!/usr/bin/env julia
# Generate figs/bootstrapping_halting.{ipe,pdf} illustrating Theorem 3.1 (Bootstrapping Engine).
# Regenerate: julia julia/bootstrapping_halting.jl

using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings

const DG = ipe_rgb(0.0, 0.55, 0.0)
const PALE_BLUE = ipe_rgb(0.92, 0.95, 1.0)
const PALE_GREEN = ipe_rgb(0.91, 0.98, 0.91)
const PALE_RED = ipe_rgb(1.0, 0.92, 0.92)
const PALE_GRAY = ipe_rgb(0.96, 0.96, 0.96)

function draw_bootstrapping(output_base::String)
    mkpath(dirname(output_base))
    artifacts = open_ipe(
        output_base;
        outputs = (:ipe, :pdf),
        width = 460.0,
        height = 204.0,
        preview = false,
    ) do fig
        add_preamble!(
            fig,
            raw"""
            \usepackage{amsmath,amssymb}
            \newcommand{\enc}{\operatorname{enc}}
            \newcommand{\dec}{\operatorname{dec}}
            \newcommand{\dom}{\operatorname{dom}}
            \newcommand{\cF}{\mathcal{F}}
            """,
        )

        set_layer!(fig, "geometry")

        # Left panel frame: Transfinite pool elimination
        draw_box!(fig, 8.0, 10.0, 212.0, 194.0; stroke = :darkgray, fill = PALE_GRAY, pen = :normal)

        # Pool bars at stages 0, 1, ..., varepsilon
        # Stage 0: full pool P_delta
        draw_box!(fig, 22.0, 142.0, 196.0, 160.0; stroke = :blue, fill = PALE_BLUE, pen = :heavier)

        # Stage 1: surviving pool + eliminated slice
        draw_box!(fig, 22.0, 108.0, 158.0, 126.0; stroke = :blue, fill = PALE_BLUE, pen = :heavier)
        draw_box!(fig, 160.0, 108.0, 196.0, 126.0; stroke = :red, fill = PALE_RED, dash = :dashed)
        draw_segment!(fig, 163.0, 111.0, 193.0, 123.0; stroke = :red, pen = :normal)
        draw_segment!(fig, 163.0, 123.0, 193.0, 111.0; stroke = :red, pen = :normal)

        # Downward transition arrows
        draw_segment!(fig, 88.0, 141.0, 88.0, 128.0; stroke = :black, pen = :heavier, arrow = :pointed)
        draw_segment!(fig, 88.0, 107.0, 88.0, 93.0; stroke = :black, pen = :normal, dash = :dotted)
        draw_segment!(fig, 88.0, 83.0, 88.0, 69.0; stroke = :black, pen = :heavier, arrow = :pointed)

        # Halting stage varepsilon < mu
        draw_box!(fig, 22.0, 49.0, 128.0, 67.0; stroke = DG, fill = PALE_GREEN, pen = :fat)

        # Bottom note box in left panel
        draw_box!(fig, 18.0, 16.0, 202.0, 38.0; stroke = :darkgray, fill = :white, pen = :normal)

        # Bridge arrow from left halting pool to right trichotomy
        draw_segment!(fig, 214.0, 102.0, 240.0, 102.0; stroke = DG, pen = :fat, arrow = :pointed)

        # Right panel frame: Halting trichotomy on S_* = S_0 cap E'_varepsilon
        draw_box!(fig, 242.0, 10.0, 452.0, 194.0; stroke = :darkgray, fill = PALE_GRAY, pen = :normal)

        # Shared vertical ordinal domain markers 0 and delta
        x0 = 286.0
        xd = 434.0
        draw_segment!(fig, x0, 28.0, x0, 166.0; stroke = :darkgray, pen = :normal, dash = :dotted)
        draw_segment!(fig, xd, 28.0, xd, 166.0; stroke = :black, pen = :heavier, dash = :dashed)

        # Row 1 (y = 148): S^*_1 (incompatible decoded pieces)
        y1 = 146.0
        draw_segment!(fig, x0, y1 + 4.0, 382.0, y1 + 4.0; stroke = :red, pen = :fat)
        draw_segment!(fig, x0, y1 - 4.0, 344.0, y1 - 4.0; stroke = :blue, pen = :fat)
        draw_segment!(fig, 344.0, y1 - 4.0, 404.0, y1 - 11.0; stroke = :red, pen = :fat, dash = :dashed)
        draw_point!(fig, 366.0, y1 + 4.0; stroke = :red, fill = :red, size = :normal, shape = :disk)
        draw_point!(fig, 366.0, y1 - 6.8; stroke = :red, fill = :white, size = :normal, shape = :fdisk)
        draw_segment!(fig, 366.0, y1 - 13.0, 366.0, y1 + 10.0; stroke = :red, pen = :normal, dash = :dotted)

        # Row 2 (y = 102): S^*_2 (compatible initial-segment pieces, bounded union domain < delta)
        y2 = 102.0
        draw_segment!(fig, x0, y2 - 3.0, 326.0, y2 - 3.0; stroke = :blue, pen = :heavier)
        draw_segment!(fig, x0, y2, 356.0, y2; stroke = :blue, pen = :heavier)
        draw_segment!(fig, x0, y2 + 3.0, 382.0, y2 + 3.0; stroke = :blue, pen = :fat)
        draw_segment!(fig, 382.0, y2 - 7.0, 382.0, y2 + 7.0; stroke = :red, pen = :heavier)
        draw_box!(fig, 383.0, y2 - 6.0, xd, y2 + 6.0; stroke = :red, fill = PALE_RED, dash = :dashed)

        # Row 3 (y = 50): S^*_3 (compatible initial-segment pieces pasting across all of [0, delta))
        draw_box!(fig, 248.0, 30.0, 446.0, 74.0; stroke = DG, fill = PALE_GREEN, pen = :heavier)
        y3 = 46.0
        draw_segment!(fig, x0, y3 - 3.0, 332.0, y3 - 3.0; stroke = DG, pen = :heavier)
        draw_segment!(fig, x0, y3 + 3.0, 384.0, y3 + 3.0; stroke = DG, pen = :heavier)
        draw_segment!(fig, x0, y3, xd, y3; stroke = DG, pen = :ultrafat, arrow = :pointed)

        set_layer!(fig, "labels")

        # Left panel labels
        draw_label!(fig, 110.0, 178.0, L"\text{\textbf{1. Shrinking Pools }} (\varepsilon < \mu)"; size = :small, halign = :center)
        draw_label!(fig, 109.0, 148.0, L"P^{(0)}_\delta = P_\delta \;\; (|P_\delta| < \mu)"; size = :small, halign = :center)
        draw_label!(fig, 90.0, 114.0, L"P^{(1)}_\delta \subsetneq P^{(0)}_\delta"; size = :small, halign = :center)
        draw_label!(fig, 116.0, 131.0, L"(g_0, E_0)"; size = :footnote, halign = :left)
        draw_label!(fig, 75.0, 55.0, L"P^{(\varepsilon)}_\delta \text{ halts}"; size = :small, stroke = DG, halign = :center)
        draw_label!(fig, 134.0, 55.0, L"(\varepsilon < \mu)"; size = :footnote, stroke = DG, halign = :left)
        draw_label!(fig, 110.0, 24.0, L"g = \enc\langle g_\zeta\rangle \text{ blocks } \mu \text{ drops}"; size = :footnote, halign = :center)

        # Bridge label
        draw_label!(fig, 227.0, 110.0, L"\cF_\delta"; size = :small, stroke = DG, halign = :center)

        # Right panel labels
        draw_label!(fig, 347.0, 178.0, L"\text{\textbf{2. Halting Trichotomy on }} S_*"; size = :small, halign = :center)
        draw_label!(fig, 252.0, 143.0, L"S^*_1:"; size = :small, stroke = :red, halign = :left)
        draw_label!(fig, 366.0, 158.0, L"\text{conflict at } \eta"; size = :footnote, stroke = :red, halign = :center)

        draw_label!(fig, 252.0, 99.0, L"S^*_2:"; size = :small, stroke = :blue, halign = :left)
        draw_label!(fig, 360.0, 113.0, L"\dom(\bigcup \cF_\delta) < \delta"; size = :footnote, stroke = :red, halign = :center)

        draw_label!(fig, 252.0, 52.0, L"S^*_3:"; size = :small, stroke = DG, halign = :left)
        draw_label!(fig, 360.0, 58.0, L"g^*_\delta = \bigcup \cF_\delta \in {}^\delta \delta \;\; (S^*_3 \in D^+)"; size = :footnote, stroke = DG, halign = :center)

        draw_label!(fig, x0, 16.0, L"0"; size = :footnote, halign = :center)
        draw_label!(fig, xd, 16.0, L"\delta"; size = :small, halign = :center)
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
