# Regenerate with: julia julia/cofinality_landscape.jl (from 01/)
using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings

function make_cofinality_landscape()
    stem = joinpath(@__DIR__, "..", "figs", "cofinality_landscape")
    mkpath(dirname(stem))
    open_ipe(stem; outputs=(:ipe, :pdf), width=430.0, height=130.0, preview=false) do fig
        add_preamble!(fig, raw"""
\usepackage{amssymb}
\newcommand{\Dia}{\diamondsuit}
\newcommand{\SNR}{\operatorname{SNR}}
\DeclareMathOperator{\cf}{cf}
\newcommand{\slice}[2]{E^{#1}_{#2}}
""")
        # Main horizontal axis of regular cofinalities \kappa <= \chi
        y0 = 60.0
        draw_segment!(fig, 28.0, y0, 404.0, y0; stroke=:black, pen=:heavier, arrow=:normal)
        draw_label!(fig, 412.0, y0, L"\lambda"; halign=:left, valign=:center)

        # Shaded regions: left (< cf \chi), critical (= cf \chi), right (> cf \chi)
        draw_box!(fig, 34.0, 38.0, 174.0, 92.0; stroke=:none, fill=:blue, opacity="10%")
        draw_box!(fig, 34.0, 38.0, 174.0, 92.0; stroke=:blue, fill=:none, pen=:normal)
        draw_box!(fig, 188.0, 38.0, 250.0, 92.0; stroke=:none, fill=:red, opacity="10%")
        draw_box!(fig, 188.0, 38.0, 250.0, 92.0; stroke=:red, fill=:none, pen=:heavier, dash=:dashed)
        draw_box!(fig, 264.0, 38.0, 386.0, 92.0; stroke=:none, fill=:blue, opacity="10%")
        draw_box!(fig, 264.0, 38.0, 386.0, 92.0; stroke=:blue, fill=:none, pen=:normal)

        # Tick marks and labels on axis
        ticks = [
            (54.0,  L"\omega",           :blue),
            (108.0, L"\omega_1",         :blue),
            (150.0, L"\cdots",           :black),
            (219.0, L"\cf\chi",          :red),
            (296.0, L"(\cf\chi)^+",      :blue),
            (356.0, L"\cdots",           :black),
        ]
        for (x, lbl, col) in ticks
            if lbl != L"\cdots"
                draw_segment!(fig, x, y0 - 5.0, x, y0 + 5.0; stroke=col, pen=:heavier)
                draw_label!(fig, x, 24.0, lbl; halign=:center, valign=:center, stroke=col)
            else
                draw_label!(fig, x, 24.0, lbl; halign=:center, valign=:center, stroke=col)
            end
        end

        # Region headers above boxes
        draw_label!(fig, 104.0, 108.0, L"\Dia_S\ \text{holds}"; halign=:center, stroke=:blue)
        draw_label!(fig, 219.0, 108.0, L"\text{critical slice}"; halign=:center, stroke=:red)
        draw_label!(fig, 325.0, 108.0, L"\Dia_S\ \text{holds}"; halign=:center, stroke=:blue)

        # Inside boxes: concise slice labels
        draw_label!(fig, 104.0, 79.0, L"\kappa < \cf\chi"; halign=:center, stroke=:blue)
        draw_label!(fig, 219.0, 79.0, L"\slice{\lambda}{\cf\chi}"; halign=:center, stroke=:red)
        draw_label!(fig, 325.0, 79.0, L"\cf\chi < \kappa \le \chi"; halign=:center, stroke=:blue)
    end
end

make_cofinality_landscape()
