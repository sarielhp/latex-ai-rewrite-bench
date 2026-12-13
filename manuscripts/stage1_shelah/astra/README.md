# Guessing initial segments at successor cardinals

Open [main.pdf](main.pdf) for the manuscript. The source is a separate exposition of Saharon Shelah's *Diamonds*, based on the supplied 7 October 2009 TeX file (SHA-256 `6dfe7e6f496359ae2d0ee4459da5bad60fb77a59624a5e5f283633d9548dc66f`). Appendix A uses the source's line numbers. Section 7 gives the historical comparison.

## Build

From the directory containing `main.tex`, use Leeni with LuaLaTeX and BibLaTeX/Biber available.

```sh
l -llm -f main.tex
```

The three figure PDFs are included. To regenerate them and their editable Ipe sources, use Julia with QuickEnv, BasicCompGeometry, LaTeXStrings, Ipe's ipetoipe, and pdfLaTeX.

```sh
export TMPDIR="/tmp/$(id -un)/astra"
export IPELATEXDIR="$TMPDIR/ipe"
mkdir -p "$IPELATEXDIR"
julia julia/pruning.jl
julia julia/rounds.jl
julia julia/split.jl
l -llm -f main.tex
```

## Verification scope

The two ordinary diamond conclusions of Claim 2.3 are proved in Sections 3 and 4. The following qualifications apply to stronger formulations.

- Claim 2.5(3) gives an increasing function on a filter-large restriction by Theorem 4.4. Theorem 5.3 gives a relative counterexample to the outer-club conclusion for general filters, starting from weak reflection. It uses [Shelah 186, Conclusion 2.10](https://shelah.logic.at/files/95073/186.pdf#page=7) in the form of Rinot's Theorem 1.12.
- Claim 3.2 is proved from the three local equalities. Theorem 5.6 constructs the full-slice uniformization forcing and proves the size and preservation bounds. Theorem 5.7 completes the argument by adding reals. The first step is an independent proof, without assuming the full Steinhorn–King construction.
- For Observation 3.4(e) and the proposed starred (f), Theorem 6.5 gives exact path criteria for Cohen forcing. Theorem 6.7 supplies an alternative forcing at **every successor** for all stationary subsets in the extension. The preparation can make old stationary sets nonstationary. Theorem 6.8 gives a relative counterexample to Cohen forcing alone starting from a Mahlo cardinal. Its proof uses [Hamkins's Key Lemma 1.1](https://arxiv.org/pdf/1607.00683#page=3).
- Section 6.6 also treats strongly inaccessible cardinals. At a weakly inaccessible cardinal that is not a strong limit, the exact threshold for destroying starred list guessing at a fixed height is a tree with fewer than λ nodes and λ branches. Whether the supremum hypothesis alone suffices in the remaining cases is not settled here.

## Proposed correction to Observation 3.4(f)

Section 6.3 reads (f) as failure of the **starred** list principle, defined in Definition 1.9. This is an editorial conjecture. The [published text, p. 2160](https://shelah.logic.at/files/95904/922.pdf#page=10) and the supplied manuscript both print the unstarred version. [Shelah 898, Definition 1.13](https://arxiv.org/pdf/0710.0157#page=15) distinguishes the two success requirements. Section 6.5 gives an example where ordinary list guessing holds and starred list guessing fails. Section 7.3 compares all four guessing principles.

## Pointers for the citation audit

- [Shelah 898, Claim 1.15(4)](https://arxiv.org/pdf/0710.0157#page=16) pairs starred list guessing with ordinary diamond at successors. Section 6.5 separates them. Appendix A records both possible one-star repairs.

- [Rinot's survey](https://papers.assafrinot.com/jensendiamond.pdf), pp. 3–6 and 15, records the older arithmetic, forcing and uniformization results.
- [Hellsten](https://www.acadsci.fi/mathematica/e-theses/hellsten.pdf), p. 21, records the ineffability exception and the converse in the constructible universe.
- [Shelah 587](https://arxiv.org/pdf/math/9707225), pp. 4–5, distinguishes cases A and E. The [Steinhorn–King abstract](https://doi.org/10.1007/BF02762048) identifies the full slice. [Shelah's account](https://shelah.logic.at/files/222503/E40.pdf), entry C3, specifies the colors and iteration. The full subscription article was unavailable for independent review.
- [Shelah 667](https://arxiv.org/pdf/math/9808140), Fact 1.2, concerns equality patterns. [Shelah 829](https://shelah.logic.at/files/95600/829.pdf), p. 133, states the finite-exception consequence. [Shelah 898](https://arxiv.org/pdf/0710.0157), Facts 1.15 and 1.17, distinguishes the list and ordinary results.
- [Rinot's note](https://papers.assafrinot.com/I%5BS%2CLambda%5D.pdf), p. 1, formulates the GCH question. The survey reports the scope of the search, without claiming an exhaustive proof that the problem remains open.

