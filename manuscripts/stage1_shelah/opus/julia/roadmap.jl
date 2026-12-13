#!/usr/bin/env julia
# Proof roadmap of the rewrite. Regenerate: julia julia/roadmap.jl
using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings
include(joinpath(@__DIR__, "common.jl"))

const W, H = 124.0, 36.0
const XL, XR = 10.0, 190.0
const Y1, Y2, Y3 = 150.0, 80.0, 10.0

function box!(fig, x, y, title, sub; color=:black)
    draw_box!(fig, x, y, x + W, y + H; stroke=color, pen=:heavier)
    draw_label!(fig, x + W / 2, y + H - 14, title; halign=:center, style=:text, stroke=color)
    draw_label!(fig, x + W / 2, y + 7, sub; halign=:center, style=:text, size=:small)
end

arr!(fig, p, q; kw...) = draw_segment!(fig, p, q; pen=:heavier, arrow=:normal, kw...)

function main()
    art = open_ipe(out_base(@__FILE__); outputs=(:ipe, :pdf), preview=false,
                   width=XR + W + 10, height=Y1 + H + 10) do fig
        add_preamble!(fig, PREAMBLE)
        box!(fig, XL, Y1, "Preliminaries", "clubs, filters, coding")
        box!(fig, XR, Y1, "Engine Lemma", L"$\theta$ rounds of elimination"; color=BLUE)
        box!(fig, XL, Y2, "Main Theorem", L"$\diamondsuit_S$ when $\mathrm{cf}(\delta)\ne\mathrm{cf}(\chi)$"; color=BLUE)
        box!(fig, XR, Y2, "Dichotomy Theorem", L"$\neg\diamondsuit_S\Rightarrow\mathrm{SNR}$"; color=BLUE)
        box!(fig, XL, Y3, "Corollary", L"$\diamondsuit_\lambda$ for $\lambda=\chi^+=2^\chi>\aleph_1$")
        box!(fig, XR, Y3, "Consistency", L"$\neg\diamondsuit_{S^{\aleph_2}_{\aleph_1}}$, \ $\neg\diamondsuit^*_S$"; color=RED)
        g = 4.0
        arr!(fig, pt(XL + W + g, Y1 + H / 2), pt(XR - g, Y1 + H / 2))
        arr!(fig, pt(XL + W / 2, Y1 - g), pt(XL + W / 2, Y2 + H + g))
        arr!(fig, pt(XR + 20, Y1 - g), pt(XL + W - 20, Y2 + H + g))
        arr!(fig, pt(XR + W / 2, Y1 - g), pt(XR + W / 2, Y2 + H + g))
        arr!(fig, pt(XL + W + g, Y2 + H / 2), pt(XR - g, Y2 + H / 2))
        arr!(fig, pt(XL + W / 2, Y2 - g), pt(XL + W / 2, Y3 + H + g))
        arr!(fig, pt(XR + 20, Y3 + H + g), pt(XL + W - 20, Y2 - g); stroke=RED, dash=:dashed)
        draw_label!(fig, 176.0, 70.0, "sharpness";
                    halign=:left, style=:text, size=:small, stroke=RED)
    end
    check_artifacts(art)
end
main()
