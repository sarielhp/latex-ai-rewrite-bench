# Stage 5 Control Arm: Neon 4-Way Blind Review of All Four Astra Versions

To separate the effect of **a second full rewrite pass** from **cross-family handoff**, we ran **GPT-6.3 Astra (High)** (`codex exec`) on its own 33-page draft (`astra/rewrite/`) using the exact same prompt and 3-pass protocol (`Turn 1` + two `"anything else?"` passes), producing [astra_astra.pdf](../docs/pdfs/astra-by-astra.pdf) (47 pp., 4 figures, 255 backward-only typed references). We then had **Gemini 4 Neon (High)**—the zero-self-bias judge across all prior rounds—blindly evaluate all four versions side-by-side (`Paper P` = `astra_astra.pdf`, `Paper Q` = `astra_opus.pdf`, `Paper R` = `astra.pdf`, `Paper S` = `astra_neon.pdf`).

## Summary Scores Table (Unblinded, Neon Judge)

| Rank | Version | Blind ID | Pages | Readability | Math Clarity | Correctness | Math Depth | Grad Student Rec | Mean |
|---:|---|---|---:|---:|---:|---:|---:|---:|---:|
| **1** | **Astra → Astra** ([astra_astra.pdf](../docs/pdfs/astra-by-astra.pdf)) | Paper P | 47 | 8.5 | **9.0** | **9.5** | **9.5** | **9.0** | **9.10** |
| **2** | **Astra → Opus** ([astra_opus.pdf](../docs/pdfs/astra-by-opus.pdf)) | Paper Q | 68 | **9.5** | **9.0** | 8.5 | 8.5 | 8.5 | **8.80** |
| **3** | **Astra → Neon** ([astra_neon.pdf](../docs/pdfs/astra-by-neon.pdf)) | Paper S | 63 | 8.5 | 8.0 | 7.0 | 9.0 | 7.5 | **8.00** |
| **4** | **Astra original** ([astra.pdf](../docs/pdfs/astra.pdf)) | Paper R | 33 | 6.5 | 6.5 | 7.0 | 9.0 | 6.5 | **7.10** |

## Surprising Result of the Control Experiment

Contrary to the intuition that same-family rewriting would stall on style inertia, **Astra → Astra (`astra_astra.pdf`, 47 pp.) jumped from 7.10 to 9.10 (+2.00 points!) and took 1st place** over both cross-family rewrites:

1. **Caught a subtle forcing bug both Opus and Neon missed and amplified:** Original Astra (p. 13) stated an unrestricted forcing-restriction rule (*"a statement about earlier names forced by a condition is forced by its restriction"*), which is false for non-absolute formulas. Only **Astra → Astra** caught and repaired it with an explicit collapse counterexample (§8.2, p. 18); **Opus** elevated the false claim into a formally "proved" lemma (Lemma 10.4(d), p. 34), and **Neon** repeated it as Property (I2).
2. **Delivered two genuine mathematical strengthenings:** Dropped $\lambda^{<\lambda}=\lambda$ from the Extraction Lemma (Lemma 3.3, deriving it from the fragment bound) and proved in §11.1 that an unattained limit-cardinal tree-power supremum forces $\mu^{<\kappa}=\lambda$, ruling out $\kappa = \omega$.
3. **Preserved full GCH-free sharpness in 21 fewer pages:** Kept the GCH-free general-filter counterexample (Thm. 6.5), proved both directions of the Quotient Lemma in half a page via dense embedding into $Q*(P/\dot{J})$ (Lemma 12.4), fixed the Mitchell two-condition lifting bug, and avoided 68-page bloat (47 pp.).
4. **Where cross-family handoff STILL uniquely won:** **Astra → Opus (`astra_opus.pdf`, 68 pp.)** earned **9.5 Readability** (vs. 8.5 for Astra → Astra) with *Idea* blocks, dependency DAG, and 9 figures—and was the **only** version to catch that Rinot's Theorem 1.12 states $\chi$-distributivity (deriving $\mathcal{P}(\chi)$ and $\chi^+$ preservation from singular $\chi$) and to correct Shelah's historical attribution below $\beth_\omega$.

Raw blind transcript: [review_neon.md]((raw blind review in reviews/raw/)).
