# Diamond at successor cardinals

Open [main.pdf](main.pdf) or start with [main.tex](main.tex). Run the commands below from this directory.

## Build

```bash
l -llm -f main.tex
```

The manuscript uses BibLaTeX and Biber. The figure PDFs are included, so a normal build does not require Julia.

## Regenerate the figures

The generators use Julia with QuickEnv, BasicCompGeometry.IpeDraw, LaTeXStrings and `ipetoipe`. Each replaces the matching editable Ipe file and vector PDF in `figs/`.

```bash
for diagram in pruning rounds split blocks
do
    julia "julia/$diagram.jl"
done
```

## Reading and checking the proofs

- Sections 1–5 prove the successor and rank theorems.
- Section 6 introduces forcing and constructs the filter counterexample.
- Sections 7–9 give the ladder iteration and the subsequent addition of reals.
- Sections 10–12 give the Cohen test, the preparatory forcing and the Mahlo example.
- Section 13 compares the literature and states the unresolved cases.
- Appendix A maps the numbering of [the Stage 1 Astra manuscript](../../stage1_shelah/astra/main.pdf) to this rewrite. Appendix B records the separate audit of Shelah's claims. Its manuscript line numbers were inherited from the supplied notes. The published item numbers are the independently usable locators.

The forcing theorem and iteration facts, Shelah's forcing for a nonreflecting set and Hamkins's Key Lemma are stated inputs. The discussion of Steinhorn and King uses Shelah's abstract and Rinot's survey. Section 8 supplies a proof for the particular system and parameters used here.
