#!/usr/bin/env julia
# Two branches of the tree of conditions in the proof of Theorem 6.15(5).
# Regenerate: julia julia/tree.jl
using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings
include(joinpath(@__DIR__, "common.jl"))

const X0 = 30.0          # x-coordinate of the ordinal 0
const ALPHA = 360.0      # x-offset of alpha
const CELL = 5.0         # width of one block cell
const NCELL = 6          # cells drawn per block (schematic for mu_l)
const H = 8.0            # height of a condition bar

# One level of a branch: block starting at d with a 1 in cell `one`,
# then a club point gamma' and the end of the new domain.
struct Level
    d::Float64
    one::Int
    gamma::Float64
    dnext::Float64
end

function draw_row!(fig, y, levels, color; shared=1)
    # the condition as one long bar from 0 to its last domain end
    draw_box!(fig, X0, y - H / 2, X0 + levels[end].dnext, y + H / 2; stroke=:black, pen=:normal)
    for (i, lv) in enumerate(levels)
        col = i <= shared ? :black : color
        x = X0 + lv.d
        draw_box!(fig, x, y - H / 2, x + NCELL * CELL, y + H / 2; stroke=col, pen=:heavier)
        for c in 1:(NCELL - 1)
            draw_segment!(fig, pt(x + c * CELL, y - H / 2), pt(x + c * CELL, y + H / 2); stroke=col)
        end
        draw_point!(fig, pt(x + (lv.one - 0.5) * CELL, y); stroke=col, fill=col, shape=:disk)
        g = X0 + lv.gamma
        draw_segment!(fig, pt(g, y - H / 2 - 3), pt(g, y + H / 2 + 3); stroke=GREEN, pen=:heavier)
    end
end

function main()
    a = [60.0, 150.0, 245.0]                 # a_0, a_1, a_2
    common = Level(a[1], 2, 103.0, 118.0)    # level 0: same choice on both branches
    top = [common, Level(a[2], 1, 194.0, 208.0), Level(a[3], 5, 292.0, 305.0)]
    bot = [common, Level(a[2], 4, 199.0, 222.0), Level(a[3], 3, 289.0, 300.0)]
    Ytop, Ybot, Yax = 74.0, 42.0, 20.0
    art = open_ipe(out_base(@__FILE__); outputs=(:ipe, :pdf), preview=false,
                   width=X0 + ALPHA + 40, height=Ytop + 28) do fig
        add_preamble!(fig, PREAMBLE)
        # ordinal axis with a_l and alpha
        draw_segment!(fig, pt(X0, Yax), pt(X0 + ALPHA + 15, Yax); arrow=:normal)
        draw_label!(fig, X0, Yax - 11, L"0"; halign=:center)
        for (l, x) in enumerate(a)
            draw_segment!(fig, pt(X0 + x, Yax - 2), pt(X0 + x, Yax + 2))
            draw_label!(fig, X0 + x, Yax - 11, latexstring("a_$(l - 1)"); halign=:center)
            draw_segment!(fig, pt(X0 + x, Yax + 2), pt(X0 + x, Ytop + H / 2 + 4); dash=:dotted)
        end
        draw_segment!(fig, pt(X0 + ALPHA, Yax - 2), pt(X0 + ALPHA, Ytop + H / 2 + 4); dash=:dashed)
        draw_label!(fig, X0 + ALPHA, Yax - 11, L"\alpha"; halign=:center)
        # the two branches
        draw_row!(fig, Ytop, top, BLUE)
        draw_row!(fig, Ybot, bot, RED)
        for y in (Ytop, Ybot)
            draw_label!(fig, X0 + 327, y - 3, L"\cdots"; halign=:center)
        end
        draw_label!(fig, X0 - 4, Ytop - 3, L"q_b"; halign=:right, stroke=BLUE)
        draw_label!(fig, X0 - 4, Ybot - 3, L"q_{b'}"; halign=:right, stroke=RED)
        # the common part p_{b|1} = p_{b'|1}
        yb = Ytop + H / 2 + 8
        draw_segment!(fig, pt(X0, yb), pt(X0 + common.dnext, yb))
        draw_segment!(fig, pt(X0, yb - 3), pt(X0, yb + 3))
        draw_segment!(fig, pt(X0 + common.dnext, yb - 3), pt(X0 + common.dnext, yb + 3))
        draw_label!(fig, X0 + common.dnext / 2, yb + 4,
                    L"p_{b\rest 1}=p_{b'\rest 1}"; halign=:center)
    end
    check_artifacts(art)
end
main()
