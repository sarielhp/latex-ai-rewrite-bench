# Regenerate: julia julia/ladders.jl (from the manuscript directory).
using QuickEnv
using BasicCompGeometry
using BasicCompGeometry.IpeDraw
using LaTeXStrings
include(joinpath(@__DIR__, "common.jl"))

# Three new ladders A_{beta_n}; hollow points are discarded (below gamma, or on an
# earlier ladder of the list), filled points form the pairwise disjoint tails.
function ladders()
    open_ipe(figpath("ladders"); outputs=(:ipe, :pdf), width=370.0, height=140.0, preview=false) do fig
        add_preamble!(fig, PREAMBLE)
        y0, g = 18.0, 92.0
        betas = (200.0, 262.0, 330.0)
        rows = (
            (48.0, [40.0, 70.0, 112.0, 150.0, 172.0, 185.0, 192.0, 196.0, 198.5], 2),
            (80.0, [60.0, 112.0, 150.0, 205.0, 228.0, 244.0, 253.0, 258.0, 260.5], 3),
            (112.0, [30.0, 80.0, 150.0, 228.0, 280.0, 305.0, 318.0, 324.0, 327.5], 4),
        )
        draw_segment!(fig, point(20.0, y0), point(350.0, y0); arrow=:normal)
        draw_segment!(fig, point(g, y0-4), point(g, y0+4))
        draw_label!(fig, g, y0-13, L"\gamma"; halign=:center)
        for (n, b) in enumerate(betas)
            draw_segment!(fig, point(b, y0-4), point(b, y0+4))
            draw_label!(fig, b, y0-13, latexstring("\\beta_", n-1); halign=:center)
        end
        # shared points between ladders
        for x in (112.0, 150.0)
            draw_segment!(fig, point(x, 48.0), point(x, x == 150.0 ? 112.0 : 80.0); stroke=:black, dash=:dotted)
        end
        draw_segment!(fig, point(228.0, 80.0), point(228.0, 112.0); stroke=:black, dash=:dotted)
        for (n, (y, xs, ndis)) in enumerate(rows)
            draw_label!(fig, 16.0, y-3, latexstring("A_{\\beta_", n-1, "}"); halign=:right)
            draw_segment!(fig, point(25.0, y), point(betas[n], y); stroke=:darkgray, pen=:normal)
            for (k, x) in enumerate(xs)
                if k <= ndis
                    draw_point!(fig, point(x, y); shape=:circle, size=:normal)
                else
                    draw_point!(fig, point(x, y); stroke=:blue, fill=:blue, size=:normal)
                end
            end
        end
    end
end
ladders()
