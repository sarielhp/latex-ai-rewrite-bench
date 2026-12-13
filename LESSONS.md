# Lessons Learned Across Two Rewrite Stages and Four Blind Evaluation Rounds

Rewriting Saharon Shelah's notoriously terse 13-page *"Diamonds"* ([arXiv:0711.3030](https://arxiv.org/abs/0711.3030)) across five frontier models, two rewrite stages, and four blind evaluation rounds produced several counterintuitive empirical findings—several of which reversed our own mid-experiment conclusions.

## 1. Second-Stage Auditing Matters More Than Model-Switching (Yet Cross-Family Checks Catch Disjoint Bugs)

After Round 3, cross-family handoff looked like an unqualified triumph: expanding Astra's compressed 33-page draft with Opus (`Astra → Opus`, 68 pp.) won **unanimously 3-for-3** (**9.13** vs. `Astra → Neon` **8.60** and original `Astra` **7.70**), with Astra itself rating Opus's rewrite **9.30** against **8.50** for its own original.

Round 4's control arm broke that narrative. Running Astra on its own draft with the identical prompt and 3-pass protocol (`Astra → Astra`, 47 pp.) vaulted **+2.00 points** on Neon's blind 4-way rubric (7.10 → **9.10**), outscoring both `Astra → Opus` (8.80) and `Astra → Neon` (8.00). Crucially, the same-family and cross-family second passes uncovered **disjoint** classes of errors:

- **`Astra → Astra` uniquely caught internal forcing logic bugs and sharpened theorems:** It was the *only* version to spot that original Astra's p. 13 forcing-restriction principle fails for non-absolute formulas (supplying a collapse counterexample in §8.2, p. 18), proved both directions of the Quotient Lemma in half a page via dense embedding into $Q*(P/\dot{J})$ (Lemma 12.4), dropped $\lambda^{<\lambda}=\lambda$ from the Extraction Lemma (Lemma 3.3), and proved in §11.1 that unattained limit-cardinal tree powers rule out $\kappa=\omega$.
- **`Astra → Opus` uniquely caught external literature and attribution bugs:** It was the *only* version to notice that Rinot's Theorem 1.12 / Shelah (1984) gives $\chi$-distributivity rather than "$<\chi^+$-sequence preservation" (explicitly deriving $\mathcal{P}(\chi)$ and $\chi^+$ preservation from singular $\chi$ in Fact 8.4 / Thm. 8.5) and to correct Shelah's historical attribution below $\beth_\omega$ (§16.1). Both `Astra → Astra` and `Astra → Neon` inherited those slips uncritically.

## 2. The `"Anything Else?"` Prompt Effect

On Turn 1, every model operates in *shipping mode*: compile cleanly, clear warnings, declare victory. Opus shipped a 29-page draft on Turn 1; `Astra → Astra` shipped 42 pages. Asking simply `"anything else?"` on Turns 2 and 3 flipped models into *skeptical-referee and research-ambition mode*:

- **Astra (Stage 1)** took `"anything else?"` as license to prove five research-level forcing results from scratch—including uniformization on $S^{\omega_2}_{\omega_1}$, club-shooting preparation, and a Mahlo/Mitchell refutation of Cohen forcing alone for Observation 3.4(e).
- **Opus (Stage 1)** jumped from 29 to 33 pages and #1 overall in Round 2 (8.90) by flagging its own unproved citations on Turn 2—then proving $(D\ell)_S \iff \diamondsuit_S$ (Prop. 6.14), approachability (Lemma 6.21 / Thm. 6.22), and the ZFC converse (Prop. 6.23)—and running fresh adversarial verifiers on Turn 3.
- **`Astra → Astra` (Stage 2)** grew from 42 to 47 pages across Turns 2–3, catching a nice-name cardinality error, supplying forward quotient factoring, simplifying five proofs, and ruling out $\kappa=\omega$.
- **Carbon** launched two independent adversarial referee passes on Turn 3 (catching a Hessenberg/Gödel-pairing circularity and fixing 11 DOIs), while **1-pass Neon** (`neon.pdf`, no follow-ups) stalled at #5 in Round 2 (7.80).

## 3. Depth vs. Ergonomics ("Too Smart Hurts Readability")

Original `Astra` earned 9.67–10.00 Depth across Rounds 1–3 by proving five major forcing results in 33 pages—including unbroken 5-page uniformization and 3.5-page Mitchell proofs—yet scored only 6.83–8.17 Clarity and 7.00–7.50 Readability (5th on Opus's Round 2 ballot at 5.5 Readability). Length alone is not the remedy: `Carbon` reached 52 pages (Depth 9.17, the only non-Astra rewrite catching all four errata E1–E4) yet also scored 7.50 Readability due to elementary padding and exclamatory prose. On the ZFC core, `Fable` (34 pp., 9.17 Readability) and `Opus` (33 pp., 9.17 Clarity) hit the sweet spot; on the full forcing monograph, `Astra → Astra` achieved 9.5 Correctness and 8.5 Readability in 47 pages—proving you do not need `Astra → Opus`'s 68 pages (8.83 Readability in Round 3 / 9.5 in Round 4, 9 figures, dependency DAG, *Idea* boxes) to make deep forcing readable.

## 4. Asymmetric Failure Modes Across Model Families

Deep, compressed models leave routine bridges and citations underspecified (broken Mitchell two-condition lifting, missing forward Quotient Lemma, unformalized $\mathbb{Q}_0$ lengths). Smoother expository models polish prose and audit citations, yet fail in three characteristic ways:

1. **Formalizing inherited false claims:** `Astra → Opus` elevated Astra's false forcing-restriction rule into a formally "proved" lemma (Lemma 10.4(d), p. 34); `Astra → Neon` repeated it as Property (I2).
2. **Quietly weakening sharp theorems:** `Astra → Opus` added full **GCH** to Theorem 8.5 despite proving the GCH-free collapse right above it in Lemma 8.1 (costing 0.5–1.0 on Depth).
3. **Inventing false side remarks:** `Fable` Remark 6.18 overlooked weakly inaccessible non-strong-limit cardinals; `Astra → Neon` claimed mutually compatible bit-flip singletons form a *"finite maximal antichain"* (Lemma 7.3(i)), wrote an impossible bijection at $\xi=1$ (Thm. 5.9), and left an $I/J$ support mismatch in Lemma 7.5.

## 5. Blind Cross-Family Judging & Self-Preference Bias

Blinding filenames does not erase stylistic fingerprints. Across Rounds 1–3, Astra exhibited a consistent **+1.10 to +1.20** self-preference (Round 2: 9.40 self vs. 8.20 external; Round 3: 8.50 vs. 7.30), driven by grading its own readability 2–3.5 points higher than Opus did. Opus had near-zero numerical self-bias (0.00 in Round 2; −0.05 in Round 3, where external judges averaged 9.15 vs. Opus's 9.10), yet still placed Opus #1 and sibling Fable #2 in Round 2 while dropping Astra to #5. Neon was the best-calibrated judge in Rounds 1–2 (0.00 and −0.30 self-delta, ranking itself 3rd and 5th) and modest (+0.45) in Round 3. Reliable evaluation requires multi-family blind panels.

## 6. Cost, Speed, and Quota Efficiency

Quality did not track compute monotonically:
- **`Astra → Astra`** produced Round 4's #1 manuscript (**9.10**, 47 pp.) in **~45 minutes** across 3 passes.
- **`Astra → Neon`** delivered a polished 63-page, 8-figure rewrite (8.60 in Round 3) in **~64 minutes** (`655k` fresh tokens, `17.9M` cache reads), punching well above its cost class.
- **`Carbon`** consumed **`1.77M` fresh tokens** (`45.7M` cache reads) over **~2.5 hours** for 4th place (8.40, 52 pp.).
- **`Opus`** logged **$52.57** list-price equivalent (~2.9h) in Stage 1 (#1 in Round 2, 33 pp.) and **$71.03** (~1.8h) in Stage 2 (68 pp.)—high return on readability and citation auditing, but expensive as a primary engine.

## 7. Practical Workflow Recommendation

For mathematicians using AI to verify and rewrite dense papers:
1. Run a **3-pass rewrite** (`prompt.md` + two `"anything else?"` referee passes) with your deepest reasoning model to expose genuine errata and preserve sharp hypotheses.
2. Run a **fresh-context second pass** to modularize monolithic proofs and audit subtle technical lemmas.
3. Run a targeted **second-family audit** specifically for external citations, historical attributions, notation collisions, and diagrams—and manually referee every *newly introduced* lemma or side remark.
