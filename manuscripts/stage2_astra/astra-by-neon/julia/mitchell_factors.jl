# Regenerate with: julia julia/mitchell_factors.jl (from 01/)
using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings

function make_mitchell_factors()
    stem = joinpath(@__DIR__, "..", "figs", "mitchell_factors")
    mkpath(dirname(stem))
    open_ipe(stem; outputs=(:ipe, :pdf), width=460.0, height=164.0, preview=false) do fig
        add_preamble!(fig, raw"""
\usepackage{amssymb}
\newcommand{\rest}{\mathbin{\upharpoonright}}
\newcommand{\HH}{\mathbb{H}}
\newcommand{\MM}{\mathbb{M}}
\newcommand{\CC}{\mathbb{C}}
\newcommand{\QQ}{\mathbb{Q}}
""")
        green = ipe_rgb(0.0, 0.6, 0.0)

        # Main top chain: V'_\nu -> W -> W[c] -> W[c][Q^*_tail] -> Top model
        nodes = [
            (46.0,  102.0, 34.0, L"V'_\nu",                             :black),
            (132.0, 102.0, 24.0, L"W",                                  :black),
            (218.0, 102.0, 28.0, L"W[c]",                               :black),
            (318.0, 102.0, 42.0, L"W[c][\QQ^*_{\mathrm{tail}}]",        :blue),
            (422.0, 102.0, 34.0, L"W_{\mathrm{top}}",                   :blue),
        ]
        for (x, y, hw, lbl, col) in nodes
            draw_box!(fig, x - hw, y - 14.0, x + hw, y + 14.0;
                      stroke=:none, fill=col, opacity="10%")
            draw_box!(fig, x - hw, y - 14.0, x + hw, y + 14.0;
                      stroke=col, fill=:none, pen=:normal)
            draw_label!(fig, x, y, lbl; halign=:center, valign=:center, stroke=col)
        end

        # Bottom intermediate target model: V[H, M_\Omega] = W[c][M_tail]
        xm, ym, hwm = 318.0, 30.0, 62.0
        draw_box!(fig, xm - hwm, ym - 15.0, xm + hwm, ym + 15.0;
                  stroke=:none, fill=:red, opacity="10%")
        draw_box!(fig, xm - hwm, ym - 15.0, xm + hwm, ym + 15.0;
                  stroke=:red, fill=:none, pen=:heavier)
        draw_label!(fig, xm, ym, L"V[\HH, \MM_\Omega]"; halign=:center, valign=:center, stroke=:red)

        # Horizontal solid arrows along top chain
        draw_segment!(fig, 84.0, 102.0, 104.0, 102.0; stroke=green, pen=:heavier, arrow=:normal)
        draw_label!(fig, 94.0, 126.0, L"\HH \rest [\nu,\Omega)"; halign=:center, stroke=green)

        draw_segment!(fig, 160.0, 102.0, 186.0, 102.0; stroke=:blue, pen=:heavier, arrow=:normal)
        draw_label!(fig, 173.0, 126.0, L"\CC_{\{\nu\}}"; halign=:center, stroke=:blue)

        draw_segment!(fig, 250.0, 102.0, 272.0, 102.0; stroke=:blue, pen=:heavier, arrow=:normal)
        draw_label!(fig, 261.0, 126.0, L"\QQ^*_{\mathrm{tail}}"; halign=:center, stroke=:blue)

        draw_segment!(fig, 364.0, 102.0, 384.0, 102.0; stroke=green, pen=:heavier, arrow=:normal)
        draw_label!(fig, 374.0, 126.0, L"\CC_{[\nu+1,\Omega)}"; halign=:center, stroke=green)

        # Diagonal arrows connecting W[c] -> V[H, M_\Omega] -> W_top
        draw_segment!(fig, 224.0, 84.0, 262.0, 48.0; stroke=:red, pen=:heavier, arrow=:normal)
        draw_label!(fig, 224.0, 56.0, L"\MM_{\mathrm{tail}}"; halign=:right, stroke=:red)

        draw_segment!(fig, 372.0, 48.0, 412.0, 84.0; stroke=:red, pen=:heavier, dash=:dashed, arrow=:normal)
        draw_label!(fig, 404.0, 56.0, L"\subseteq"; halign=:left, stroke=:red)

        # Method annotations underneath arrows + top Hamkins span
        draw_label!(fig, 94.0, 72.0, L"\nu\text{-cc sq.}"; halign=:center, stroke=green)
        draw_segment!(fig, 160.0, 140.0, 272.0, 140.0; stroke=:blue, pen=:normal)
        draw_segment!(fig, 160.0, 136.0, 160.0, 140.0; stroke=:blue, pen=:normal)
        draw_segment!(fig, 272.0, 136.0, 272.0, 140.0; stroke=:blue, pen=:normal)
        draw_label!(fig, 216.0, 150.0, L"\text{Hamkins Key Lemma}"; halign=:center, stroke=:blue)
        draw_label!(fig, 374.0, 72.0, L"\text{ccc sq.}"; halign=:center, stroke=green)
    end
end

make_mitchell_factors()
