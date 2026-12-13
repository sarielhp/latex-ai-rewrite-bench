# Experimental Workflow & Methodology

## 1. Benchmark Task & Source Paper

We used Saharon Shelah's landmark 13-page set-theory paper *"Diamonds"* (Publ. No. 922; [arXiv:0711.3030](https://arxiv.org/abs/0711.3030); *Proceedings of the American Mathematical Society* 138 (2010), no. 6, pp. 2151–2161, DOI `10.1090/S0002-9939-10-10254-8`). The paper proves in ZFC that whenever $\lambda = \chi^+ = 2^\chi$ and $S \subseteq \{\delta < \lambda : \operatorname{cf}(\delta) \neq \operatorname{cf}(\chi)\}$ is stationary, $\diamondsuit_S$ holds (hence $\diamondsuit_{\chi^+} \iff 2^\chi = \chi^+$ for every uncountable $\chi$), together with a singular-cardinal strong non-reflection ($\mathrm{SNR}$) dichotomy and two forcing sharpness results. Shelah's original LaTeX and PDF are **not** redistributed in this repository; readers should obtain the source from arXiv.

## 2. Rewrite Protocol (Stage 1 & Stage 2)

Each model ran in its own isolated directory containing:
- `prompt.md` — the exact verification, literature-audit, exposition, figure-generation (Julia + `QuickEnv` + `BasicCompGeometry.IpeDraw`), and LaTeX quality-gate prompt ([prompt.md](prompt.md)).
- `shelah/` (Stage 1) or `astra/` (Stage 2) — read-only copy of the source manuscript's LaTeX and compiled PDF.
- `01/` — output directory for the rewritten LaTeX, figures, Julia scripts, and compiled PDF (compiled via `l -llm -f`, where `l` is `leeni`, a XeLaTeX/BibLaTeX build wrapper equivalent to `latexmk`).

### Multi-Pass `"Anything Else?"` Protocol
- **Turn 1:** `"Read prompt.md and apply it to shelah/, storing the rewrite in 01/."` (In Stage 2, applied to `astra/` with the explicit instruction to preserve all theorems and forcing constructions while maximizing clarity, modularity, and readability.)
- **Turn 2 & Turn 3 (same conversation via `--resume`):** After Turn 1 finished compiling, we resumed the exact same conversation twice with `"anything else?"`.
  - **Neon (Stage 1)** ran Turn 1 only (1 pass).
  - **Fable, Astra, Carbon, Opus (Stage 1)** and **Astra→Astra, Astra→Opus, Astra→Neon (Stage 2)** all received the two `"anything else?"` follow-ups.

### Models & Harnesses Used
- **GPT-6.3 Astra (High):** OpenAI Codex CLI (`codex exec -m gpt-6.3-astra -c model_reasoning_effort=high`)
- **Claude Opus 5.5 (High):** External Claude Code CLI (`claude --model opus --effort high`)
- **Claude Fable 5.2 (High):** Claude Code CLI (`claude-fable-5-2`)
- **Gemini 4 Carbon (High):** Antigravity CLI (`agy --model gemini-4-carbon-high`)
- **Gemini 4 Neon (High):** Antigravity CLI / isolated subagent (`gemini-4-neon-high`)

## 3. Blind Comparative Review Protocol

Across all four evaluation rounds, every manuscript was copied into a fresh isolated blind directory with shuffled anonymous filenames (`Paper_A`–`Paper_D`, `Paper_1`–`Paper_6`, `Version_X`–`Version_Z`, `Paper_P`–`Paper_S`) alongside plain-text extractions (`pdftotext`) for convenience while instructing judges to inspect the PDFs directly for formulas, typography, figures, and tables.

### Judges & Rubric
Three independent judges—**Claude Opus 5.5 (High)**, **GPT-6.3 Astra (High)**, and **Gemini 4 Neon (High)**—scored each manuscript from **0 to 10** (0.5 increments permitted) on five equally weighted criteria:
1. **Readability (0–10):** Prose quality, pacing, intuition, layout, figures.
2. **Mathematical Clarity (0–10):** Precision of definitions, dependency order, modularization, notation hygiene.
3. **Correctness (0–10):** Soundness of theorems, proofs, edge cases, forcing constructions, and accuracy of errata diagnoses.
4. **Mathematical Depth (0–10):** Completeness and fidelity of all ZFC theorems, sharp hypotheses, forcing proofs, and conceptual insight.
5. **Grad Student Recommendation (0–10):** Suitability as a primary text for a mathematics graduate student in set theory.

Each judge also produced a **strict overall ranking (no ties)**, a single graduate-student recommendation, a cross-manuscript technical audit, and per-paper reviews with theorem/page citations.

### Four Evaluation Rounds
1. **Round 1 (4-paper Shelah review):** `shelah`, `fable`, `astra`, `neon` judged by Opus, Astra, and Neon.
2. **Round 2 (6-paper Shelah review):** Added `carbon` and `opus` (all 6 manuscripts) judged by Opus, Astra, and Neon.
3. **Round 3 (3-way Astra rewrite review):** `astra` (original), `astra-by-opus`, and `astra-by-neon` judged by Opus, Astra, and Neon.
4. **Round 4 (4-way Astra self-rewrite control):** Added `astra-by-astra` (same-family control arm) and judged all four Astra versions blindly with Neon (the lowest self-bias judge across Rounds 1–3).

## 4. Methodological Caveats

1. **Confirmation turns on `"anything else?"`:** When asked `"anything else?"`, Carbon and Neon acted immediately, whereas Opus and Astra paused to present prioritized checklists and ask confirmation; brief confirmation turns instructed them to execute their proposed audits/fixes.
2. **Claude CLI advisor setting:** In the external `claude` CLI runs (both Stage 1–2 Opus rewrites and Rounds 2–3 Opus judging), passing `--settings '{"advisorModel":null}'` emitted a schema validation warning (expecting a string) and was ignored, leaving the local CLI's configured `advisorModel` active during those runs.
3. **Single-paper benchmark ($n=1$):** All rewrites target one dense combinatorial set theory / forcing paper; conclusions about model rankings may vary on other mathematical subfields.
4. **Single-judge Round 4 control:** Round 4 (`astra-by-astra` control arm) was judged solely by Neon to avoid tripling review cost after Rounds 1–3 established Neon's calibration and low self-bias.
