# LaTeX AI Rewrite Benchmark

**[Website (GitHub Pages)](https://sarielhp.github.io/latex-ai-rewrite-bench/) · [Rankings & Tables](https://sarielhp.github.io/latex-ai-rewrite-bench/rankings.html) · [PDFs & LaTeX](https://sarielhp.github.io/latex-ai-rewrite-bench/manuscripts.html) · [Errata Audit](https://sarielhp.github.io/latex-ai-rewrite-bench/errata.html) · [Lessons Learned](LESSONS.md) · [Workflow](WORKFLOW.md) · [Main Prompt](prompt.md) · [Blind Reviews](reviews/)**

**Can frontier AI models verify and rewrite a notoriously dense research paper in set theory into a clean, self-contained, graduate-readable monograph?**

This repository is the full-paper sequel to the **[LaTeX Proof Editing Benchmark](https://sarielhp.github.io/latex-proof-edit-bench/)**. Starting from Saharon Shelah's 13-page landmark paper *"Diamonds"* (Publ. No. 922; [arXiv:0711.3030](https://arxiv.org/abs/0711.3030), *Proc. AMS* 138 (2010), 2151–2161 — not redistributed here), we ran five models independently (Stage 1) and then ran a second-stage rewrite experiment on the deepest Stage 1 draft (Stage 2), evaluating all versions across four blind cross-family refereeing rounds.

> **Here is the version you want to read:** [**Astra → Astra (47 pp., PDF)**](https://sarielhp.github.io/latex-ai-rewrite-bench/pdfs/astra-by-astra.pdf) ([LaTeX source](manuscripts/stage2_astra/astra-by-astra/)) — #1 in the final Round 4 blind control (**9.10/10**, Correctness **9.5**, Depth **9.5**, GCH-free, zero new forcing bugs). For a gentler first read with *Idea* boxes and 9 diagrams, pair it with [**Astra → Opus (68 pp., PDF)**](https://sarielhp.github.io/latex-ai-rewrite-bench/pdfs/astra-by-opus.pdf) ([LaTeX source](manuscripts/stage2_astra/astra-by-opus/) — #1 unanimous in Round 3's 3-judge panel at **9.13/10** [Readability 8.83, Grad Rec 9.33] and **9.5 Readability** in Round 4).

## Lessons Learned

- **A second pass beats switching models—mostly.** In Round 4's control arm, self-rewriting (Astra → Astra, 47 pp.) jumped **+2.00 points** over original Astra (7.10 → 9.10), beating both Astra → Opus (8.80) and Astra → Neon (8.00). Most of the gain came from a fresh-context audit pass rather than model handoff alone.
- **`"Anything else?"` flips shipping mode into referee mode.** Turn 1 ships a compiling draft (Opus 29 pp., Astra → Astra 42 pp.). Two `"anything else?"` follow-ups triggered proof audits that added approachability and $(D\ell)_S \iff \diamondsuit_S$ (Opus, #1 in Round 2), caught a nice-name error, and strengthened the Extraction Lemma (Astra → Astra). One-pass Neon trailed at #5 (7.80).
- **Depth hurts readability—until modularized.** Original Astra hit 9.67–10.0 Depth in 33 dense pages but scored 7.00–7.50 Readability; Carbon bloated to 52 pp. (7.50). Unpacking to 47 pp. (Astra → Astra, 8.5 Readability) or 68 pp. (Astra → Opus, 8.83 in Round 3 / 9.5 in Round 4) unlocked all five forcing proofs without losing rigor.
- **Failure modes are asymmetric, so cross-family checks still matter.** Astra → Astra alone caught original Astra's false forcing-restriction rule (which Astra → Opus formally "proved" in Lemma 10.4(d)). Conversely, Astra → Opus alone caught Rinot Thm. 1.12's $\chi$-distributivity nuance and Shelah's $\beth_\omega$ attribution, while smoother rewriters occasionally weakened theorems (unnecessary GCH) or introduced false side remarks.
- **Blind panels need multiple families.** Even blinded, Astra showed **+1.10 to +1.20** self-preference; Opus had ~0 mean delta yet ranked Claude siblings #1/#2 in Round 2; Neon ranged from −0.30 to +0.45.
- **Practical recipe:** Run a 3-pass rewrite with your deepest reasoning model, run a fresh-context second pass to audit and modularize, then use a second model family specifically for citation audits, notation hygiene, and diagrams.

Read the full analysis in **[LESSONS.md](LESSONS.md)**, inspect all score tables on **[Rankings](https://sarielhp.github.io/latex-ai-rewrite-bench/rankings.html)** ([raw JSON](data/scores.json)), or browse the raw blind referee transcripts in **[reviews/](reviews/)**.

## Credits & License

Conceived and directed by Sariel Har-Peled. Manuscript rewrites and blind refereeing were executed with **GPT-6.3 Astra**, **Claude Opus 5.5**, **Claude Fable 5.2**, **Gemini 4 Carbon**, and **Gemini 4 Neon**. Original source paper: Saharon Shelah, *"Diamonds"* ([arXiv:0711.3030](https://arxiv.org/abs/0711.3030)). Benchmark materials and AI-generated expositions are released under the [MIT License](LICENSE).
