Read the paper at <SOURCE_PATH>, rigorously verify its mathematics, and produce a completely rewritten, self-contained exposition saved in <OUTPUT_DIR> (leave the original files untouched).

Target audience: a strong undergraduate in mathematics. The rewrite must be readable from start to finish without logical gaps, unstated assumptions, or forward references, while remaining mathematically faithful and completely rigorous.

Follow these phases in order:

### 1. Mathematical Verification (Before Rewriting)
- Check every definition, hypothesis, quantifier order, edge/boundary case, proof step, and cited claim line by line.
- Do not trust "clearly," "similarly," "w.l.o.g.," or "the proof is straightforward"—reconstruct and verify every omitted argument yourself.
- Classify every issue you find into:
  1. Minor typos or notation mismatches.
  2. Omitted verifications or missing side hypotheses (supply complete proofs or explicit conditions).
  3. Substantive mathematical gaps or false claims: do not paper over them. Construct an explicit counterexample where a statement fails as written, state and prove the strongest true corrected version, and clearly mark any regime where a claim remains unverified.

### 2. Literature Survey and Citation Audit
- Survey the related literature to situate the paper's results, predecessors, and follow-ups accurately.
- Verify bibliographic metadata (authors, titles, venues, years, pages) and confirm what cited works actually establish before attributing results to them.
- Include a clear, well-organized historical survey, a structured summary table comparing prior results with the paper's main theorems, and a clear statement of the main open problems.

### 3. Self-Contained, Undergraduate-Readable Exposition
- **Preliminaries:** Add a self-contained background section defining all specialized terminology and proving the standard auxiliary lemmas and folklore facts actually used in the paper. If a later section relies on heavy external machinery (e.g., forcing, spectral sequences, etc.), add a concise primer stating the exact facts used.
- **Logical order:** Eliminate forward references. Reorder lemmas and helper theorems so every proof depends only on definitions and results already established (for example, prove a bootstrapping/helper engine before the main theorem that invokes it).
- **Intuition and clarity:** Open each major section or proof with a short intuitive overview explaining *why* the argument works before diving into formalism. Add concrete examples to illuminate unfamiliar definitions or parameters.
- **Clean notation:** Simplify unnecessarily heavy or multi-indexed notation whenever a cleaner equivalent formulation exists. Avoid colliding variable names (such as lowercase `a`) and ambiguous pronouns.
- **Completeness:** Break long arguments into named claims/lemmas and frequent subsections/paragraphs so the proof structure is easy to follow.

### 4. Figures
- Add diagrams wherever a visual clarifies a core mechanism, case split, construction, or proof idea.
- Use reproducible generator scripts (e.g., Julia with QuickEnv and BasicCompGeometry.IpeDraw) producing both vector PDFs and editable sources (`.ipe`) using the paper's exact LaTeX notation.
- Keep captions brief and focused; render and visually inspect every figure for clipping, overlaps, contrast, and legibility before integrating it.

### 5. Verification Appendix and LaTeX Quality Gate
- Include an appendix with a concise audit table mapping each definition, theorem, lemma, and remark in the original paper to its counterpart in the rewrite, explicitly documenting every gap filled, repair made, and substantive erratum discovered.
- Organize the LaTeX cleanly (`prefix.tex`, BibLaTeX/Biber `references.bib`, typed label/reference macros, named citations, figures in `figs/`, generator scripts in `julia/`).
- Compile the final manuscript (e.g., via `l -llm -f`), ensure zero compilation errors, zero unresolved references (`??`), and no bad overfull boxes, and visually inspect rendered PDF pages (title/TOC, tables, figures, dense proofs, and bibliography) to catch layout or formatting issues before reporting completion.
