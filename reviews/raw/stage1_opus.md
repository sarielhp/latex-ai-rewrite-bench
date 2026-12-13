# Blind comparative review of Papers A–D: Shelah's *Diamonds* (Paper B) and three expository rewrites

I read all four manuscripts in full, using the text extractions throughout. I also rendered and inspected sample PDF pages (A p. 13, B pp. 5, 9, C pp. 1, 14, D p. 15) to check layout, figures and the exact printed formulas of B's Claim 2.5(3). Page numbers below are PDF page indices, which match the printed folios. I checked by hand every core proof and every claimed erratum. The one exception is Paper C's three long original forcing constructions (Theorems 5.6, 6.7, 6.8): I verified their architecture and key steps, but not every line.

---

### 1. Summary Scores Table

| Paper | Readability | Mathematical Clarity | Correctness | Mathematical Depth | Grad Student Rec | Mean | Final Rank |
|---|---|---|---|---|---|---|---|
| Paper A | 9 | 9 | 8.5 | 8.5 | 9 | 8.80 | 2 |
| Paper B | 3 | 3.5 | 5 | 7 | 3 | 4.30 | 4 |
| Paper C | 6 | 6.5 | 8.5 | 10 | 6.5 | 7.50 | 3 |
| Paper D | 9 | 9.5 | 9 | 8.5 | 9.5 | 9.10 | 1 |

---

### 2. Final Ranking & Graduate Student Recommendation

**1st: Paper D.** It has the cleanest proof architecture of the four:
- **The "engine" (Thm 3.3, pp. 14–16).** It is phrased with test sequences and a three-way alternative (Claim 3.4). This removes all of the original's E′_ε bookkeeping and avoids the need for a range-closure club.
- **The SNR dichotomy (Thm 5.5).** It uses one decoded coordinate, γ, so no ordinal-arithmetic re-indexing is needed.
- **Kunen's lemma as a template.** Kunen's lemma (Prop 2.17) is proved first, and its "join the counterexamples" trick is reused in the main theorem.
- **Honest audit.** The errata audit (App. A) is graded T/G/E and correct. Every regime D could not settle is stated openly (Problem 1.3, Remarks 5.7, 6.17).
- **Few flaws.** I found only minor overstatements.

**2nd: Paper A.** It is the most polished and most self-contained text, with figures for every key argument, a good survey table and a forcing primer. Its errata diagnoses are all correct. It is broader than D in the forcing section: Prop 6.4 shows that Add(λ, λ⁺) always forces ♦_S, and Thm 6.5 also kills (Dℓ)*_S. It falls behind D on three counts:
- It repeats the false folklore that ♦*_S holds in L at *every* regular cardinal (p. 4).
- It calls Shelah's general-filter claim "false" on the strength of a configuration it never shows to be consistent (Remark 5.9).
- Its proof of the dichotomy is somewhat heavier, because it re-indexes with χ_γ·β+ε.

**3rd: Paper C.** It is the deepest paper by a wide margin and has the most complete audit:
- **Consistency counterexample (Thm 5.3)** to the general-filter form of Claim 2.5(3).
- **Exact Cohen-extension criterion (Thm 6.5)** for ♦*_S and (Dℓ)*_S, in terms of the path counts |L_δ|.
- **Preparation forcing (Thm 6.7)** that proves Observation 3.4(e) and the corrected 3.4(f) at every successor cardinal.
- **Mahlo-relative model (Thm 6.8)** in which Cohen forcing alone fails. This settles the regime that D leaves open and that A flags.
- **Independent uniformization proof (Thm 5.6)** instead of citing Shelah [Sh:587].
- **Correction about L:** ♦* fails at ineffable cardinals.

Its prose, however, is extremely compressed, uses idiosyncratic terms ("trials", "fragments", "readers") and switches notation (E^λ_κ, C_λ). Its long forcing proofs are dense blocks of text without numbered steps. It reads as a research audit, not a textbook.

**4th: Paper B (original).** The ideas are brilliant and the headline theorems are true. But it is terse, uses forward references, and is riddled with typos. It also contains several genuine mathematical errors:
- Observation 3.4(f) is false, and contradicts the paper's own Claim 2.3(1).
- Claim 2.5(3) overclaims for general filters.
- ⊞5 and ⊞6 test different properties.
- ⊞7 refers to a stationary subset of S∩δ, which cannot exist.
- As printed, the club E_g is empty.
- The statement that ♦* holds in L at every regular cardinal is false at ineffables.

**Recommendation for a set-theory graduate student: Paper D.** It teaches the theorem and its two main techniques with the least friction and no false statements a student could absorb:
- the coding/join trick (Kunen → main theorem);
- the pruning engine.

Every repair is localized and justified, and open points are flagged as open.

Trade-offs among the top three:
- **Paper A** is the better choice for someone who wants more scaffolding (full proofs of Fodor's lemma and the Δ-system lemma, figures, a historical table). Its Section 6 also gives a fuller forcing picture (Prop 6.4, Thm 6.5(ii) via elementary submodels, a technique worth learning). A good plan is to read D and then A's Section 6.
- **Paper C** is the right *second* reading for a student moving toward research on 3.4-style sharpness. Its Section 6 and its appendix are the most informative documents in the set, but it should not be the first text.

---

### 3. Cross-Manuscript Technical Audit

#### 3.1 Main ZFC theorem (guessing pools → diamond)

| | Engine (B's 2.5(2)) | Uniform level (B's 2.5(1)) | Notes |
|---|---|---|---|
| **B** (pp. 4–7) | Induction on ε<χ with v̄^ε, E_ε, E′_ε and a three-way split S₁*, S₂*, S₃*; closes with "easily". Proved *after* use in 2.5(1). | ⊛7 via the coding cd, then "as cf(δ*) ≠ cf(χ) … it follows". | Idea correct. Clause ⊠4(f) is quantified over E′_ε, where it must be the newly chosen E_ε. The claim that the glued guesses map into δ is unjustified. The existence of cd with cd(ᾱ) ≥ sup ᾱ is asserted without proof. 2.5(1) claims ♦_{D+S}, but 2.5(2) delivers only ♦_D. |
| **A** (Thm 3.1, pp. 12–15; Thm 4.1, pp. 16–18) | Moved first. v^ε_δ is defined directly as the set of pairs surviving all ζ<ε. The shrinking clause is quantified over E_ε. A closure club E_cl ensures every glued guess maps into δ. | Lemma 2.3 (cofinality separation) and Lemma 2.12 (an explicit cd with cd(ᾱ) ≥ sup ᾱ). | Correct and complete. Faithful to Shelah's structure. |
| **C** (Lemma 2.3, p. 6; Thm 3.2, p. 7) | Abstract version over families F_δ of size <θ. Trial i uses the reader π_i. The guess is replaced by zero when it is illegal, and loss is forced on B_i via closure under g_i. | Only r_G(α) needs to lie in U_{δ,t}; the domain α comes for free. About half a page. | Correct and the shortest proof. Shows that injective coding suffices and that the list f̄ need not be exhaustive. Very terse. |
| **D** (Thm 3.3, pp. 14–16; Thm 4.1, pp. 16–18) | "Successful test sequence" plus Claim 3.4 (guess right, or lose a pair, or the survivors are bounded). No E′_ε is needed. The range problem is avoided by the relaxation lemma (Lemma 2.11(b)). | Catching lemma (Lemma 2.19, with finite sets F_α), plus Example 2.20 showing that the hypothesis cf δ ≠ cf χ is sharp. | Correct and the most transparent. Remark 3.6 accurately lists the hypotheses that can be dropped. |

#### 3.2 Singular χ / SNR dichotomy (B's Claim 2.5(3), Claim 2.3(2))

**Bugs in B (pp. 8–9) and how each rewrite handles them:**

| Bug in B | A | C | D |
|---|---|---|---|
| (i) ⊞5(b) defines h(β) by g↾α₁ = f¹_{α₂,ε} (decoded), but ⊞6 proves the version with the undecoded f_{α₂}. Only the latter makes Case 2 work. | ✓ fixed (eq. 5.4; Table 2) | ✓ fixed (p. 32) | ✓ fixed (E2, p. 31) |
| (ii) As printed, E_g requires h_g(α) < δ for all α<λ, so it is empty. | silently fixed | ✓ flagged (p. 32) | ✓ flagged (T10) |
| (iii) ⊞7 invokes a stationary subset of δ∩S, which cannot exist: S ⊆ S^λ_κ, and S^λ_κ∩δ misses the club acc(C_δ). The argument needs points of cofinality <κ and δ ∈ acc(E_g). | repaired via T∩E_g∩acc(C_δ), not explicitly flagged | ✓ flagged | ✓ flagged |
| (iv) Case 1: the size bound ignores κ, and the w.l.o.g. "δ divisible by χ" is clumsy. | χ_γ > κ, closure club C_mult | single coordinate (Lemma 4.3) | single coordinate (Thm 5.5) |

**Validity of the repaired proofs.**
- **A** (Thm 5.6, Claims 5.7–5.8, pp. 20–23): correct.
- **C** (Lemma 4.3, Thm 4.4, p. 9): correct and shortest.
- **D** (Thm 5.5, pp. 19–21): correct and the clearest.

**General-filter overclaim.** B's 2.5(3) concludes SNR(λ,S,κ) for an arbitrary λ-complete D ∋ S. The proof only yields sets E_γ ∈ D, not clubs. All three rewrites diagnose this correctly and state the correct conclusion: either ♦_{D+S}, or h is increasing on clubs for δ ∈ S∩E with E ∈ D. They differ in how far they push the refutation:
- **A**, Remark 5.9 (p. 23): calls the claim "false" via a hypothetical configuration (S = S₁ ⊔ S₂ with ¬♦_{S₁} and ¬SNR(λ,S₂,κ)) but never shows that configuration is consistent. This is an overclaim.
- **D**, Remark 5.7 (pp. 21–22): sketches a concrete model (Harrington–Shelah [HS85], plus □_{ℵ_{ω₁}} from L, plus the forcing of [Sh:186]) and honestly labels it "probably false / unverified". The sketch is sound.
- **C**, Thm 5.3 (pp. 11–12): states and proves a consistency counterexample from ¬SNR(µ,κ), citing Shelah [Sh:186] as stated in Rinot's survey. It is correct as far as I can check, and the most decisive of the three.

**"W.l.o.g. E = λ" in B's Def 2.1.**
- A (Lemma 5.3, p. 19) gives the slickest proof for the full slice: h′ = h∘(continuous enumeration of E). Remark 5.4 shows the claim fails for localized S (conditionally).
- D (Lemma 5.8, p. 22) is correct but roundabout (an induction on "good functions"). Its counterexample in Remark 5.9 uses a non-stationary S, which D acknowledges.
- C (p. 8) handles κ = ω separately.

**Observation 2.6.** Its premise is garbled in B: "S^λ_{κ*} strongly does not reflect … for every κ ∈ Reg∩κ*" (confirmed in the PDF, p. 9). It is also unproved. A (Prop 5.11), C (§4.3) and D (Prop 5.10) all reconstruct and prove it correctly.

#### 3.3 Forcing / sharpness results

**B's Claim 3.2: failure of ♦ on S^{ℵ₂}_{ℵ₁} with 2^{ℵ₀} = 2^{ℵ₁} = ℵ₂.**
- B (p. 11) has typos: "2^{ℵ_ℓ} = ℵ_ℓ", and "(∗)" where "(∗∗)" is meant. It also asserts P∗Q ≡ P×Q even when Q is a P-name, which is false in general. Only C flags the product issue.
- A (Lemma 6.1, Thm 6.2, pp. 25–27) and D (Lemma 6.9, Thm 6.11, pp. 25–26) give complete proofs, with uniformization ([Sh:587]) as a black box.
- C (Thms 5.6–5.7, pp. 12–18) additionally proves the uniformization forcing from scratch, with a ♦_{ω₁}-guided iteration. It is plausible and impressive, but very hard to verify.

**B's Observation 3.4 (p. 12), stated without proof ("the proof is straight").**

- **Clause (f) is false as printed.** It asserts that (Dℓ)_S fails after Add(λ, λ⁺) whenever |α|^{⟨cf α⟩_tr} = λ. Take 2^{ℵ₀} = 2^{ℵ₁} = ℵ₂, λ = ℵ₂ and S ⊆ S^{ℵ₂}_{ℵ₀}. The hypothesis of (f) holds, yet B's own Claim 2.3(1) gives ♦_S, and hence (Dℓ)_S. Moreover, Add(λ,1) forces ♦.
  - All three rewrites catch this: A (pp. 28–29, two counterexamples plus Prop 6.4), C (Thm 6.2, which covers *all* stationary sets of the extension, and §6.5), D (Remark 6.18, Cor 6.16).
  - All three propose reading (f) as ¬(Dℓ)*_S, which is correct.
  - D's added claim that the starred (f) "carries no information beyond (e)" overlooks weakly inaccessible, non-strong-limit λ = λ^{<λ}. C explicitly treats this case (§7.3).
- **Clause (e).**
  - A proves it under the extra hypothesis that θ^{<κ} < λ for every θ < λ (Thm 6.5, elementary-submodel tree argument), and says honestly that this hypothesis is needed for its proof (Remark 6.6).
  - D proves it under the per-point condition |α|^{<cf α} = |α| (Thm 6.15, closed family of conditions, no submodels) and declares the remaining regime unverified (Remark 6.17).
  - C goes further:
    - an exact criterion: ♦*_S fails iff {δ : |L_δ| > |δ|} is stationary (Thm 6.5);
    - an existence proof at every successor via a preliminary club-shooting forcing (Thm 6.7);
    - a model from a Mahlo cardinal with λ = ω₂ = 2^ω and tr(ℵ₁,ω₁) = ℵ₂ in which ♦* survives Add(λ, λ⁺) on some stationary S ⊆ E^{ω₂}_{ω₁} (Thm 6.8).

  These three accounts are mutually consistent. C's model lies exactly in D's open regime, and it violates A's hypothesis, so it confirms that both restrictions are genuinely needed for Cohen forcing alone.
- **Def 3.5(1)** omits the "sup" and counts |T| where the number of κ-branches is meant. All three rewrites fix this.

#### 3.4 Errata ledger

| B issue (page) | Real? | A | C | D |
|---|---|---|---|---|
| ⊠4(f) quantified over E′_ε (p. 6) | Yes | ✓ | ✓ (with test example, p. 31) | ✓ (T6; avoided entirely) |
| Glued guesses not shown to map into δ (p. 7) | Yes (gap) | ✓ E_cl | ✓ | ✓ relaxation lemma |
| ⊞5/⊞6 mismatch (p. 9) | Yes | ✓ | ✓ | ✓ |
| ⊞7: S∩δ is non-stationary in δ (p. 9) | Yes | implicit | ✓ | ✓ |
| E_g empty as printed (p. 9) | Yes | silent | ✓ | ✓ |
| 2.5(3) for general D (p. 5) | Overclaim | ✓ (refutation not shown consistent) | ✓ (consistency proof) | ✓ (sketch, hedged) |
| W.l.o.g. E = λ (p. 4) | Yes, for localized S | ✓ | ✓ | ✓ |
| Obs 2.6 garbled and unproved (p. 9) | Yes | ✓ | ✓ | ✓ |
| 3.2: typos; P∗Q vs P×Q (p. 11) | Yes | typos only | ✓ all | typos only |
| 3.4(f) false (p. 12) | Yes | ✓ | ✓ | ✓ |
| 3.4(e) unproved; Cohen-only proof insufficient in some regime (p. 12) | Yes (C, relative to a Mahlo cardinal) | partial | ✓ resolved | partial, flagged |
| ♦* in L at every regular cardinal (p. 2) | False at ineffables | **repeated** (p. 4) | ✓ refuted (p. 29) | hedged (successors only) |

**New issues introduced by the rewrites:**
- **A:**
  - p. 4: ♦* in L stated for every regular cardinal.
  - Remark 5.9 (p. 23): "false" claimed without a consistent model.
  - p. 28: "an ℵ₁-tree of size ℵ₁ with ℵ₂ branches is a Kurepa tree" should say *weak* Kurepa tree, and the accompanying consistency claim is unsupported.
  - Prop 6.4(b) (p. 28): asserts Add(λ,1) ≃ R_S without proof (folklore).
  - Thm 6.5(d)(i): the parenthetical needs a bounded part of S discarded.
- **C:**
  - No errors found in the parts I verified.
  - Thms 5.6, 6.7, 6.8 are long and only partly verifiable.
  - Theorem 5.3 depends on external results (Shelah [Sh:186] as formulated in Rinot's survey).
- **D:**
  - p. 29: the claim that the starred (f) is contained in (e) fails at weakly inaccessible cardinals.
  - p. 3: (Dℓ)_S is described as allowing "|δ| guesses" (it allows <λ).
  - p. 3 vs p. 29: the tree condition is called "necessary" in the statement of Theorem D, while Remark 6.19 says necessity is unverified.

---

### 4. Detailed Per-Paper Reviews

#### Paper A

**Strengths**
- **Motivation.** §1.1 explains why ♦_{χ⁺} forces 2^χ = χ⁺. The survey (§1.3) comes with a clear table (p. 5).
- **Self-contained preliminaries.** Clubs, Fodor's lemma, filters, the equivalence of the set and functional versions (Lemma 2.10), Kunen's ♦⁻ ⇔ ♦ for all regular λ (Prop 2.11), and an explicit construction of cd with cd(ᾱ) ≥ sup ᾱ (Lemma 2.12, p. 11).
- **Dependency order.** The engine (Thm 3.1, p. 12) comes before its use. Its two repairs (E_cl, and E_ε in place of E′_ε) are announced explicitly.
- **SNR section.** Lemma 5.3 gives the elegant reduction to E = λ, and Thm 5.6 is fully repaired. Figures 1–3 genuinely aid understanding.
- **Errata audit.** The treatment of 3.4(f) (pp. 28–29) is excellent: two counterexamples plus the general Prop 6.4. Thm 6.5 proves the failure of ♦* and (Dℓ)* by a standard elementary-submodel tree argument, and is honest about its extra hypothesis (Remark 6.6).
- **Appendix table** (p. 32) maps every item of B to its counterpart.

**Weaknesses / issues**
- p. 4: ♦*_S is said to hold in L "for every regular uncountable λ". This is false at ineffable cardinals.
- Remark 5.9 (p. 23): "that stronger wording is false" rests on a hypothetical configuration whose consistency is not shown.
- p. 28: the remark on tree powers says "Kurepa" where *weak* Kurepa is meant, and its consistency claim is unsupported.
- Prop 6.4(b): the equivalence of Add(λ,1) with R_S is asserted without proof. It is also unnecessary, since a direct density argument suffices.
- Case 1 of Thm 5.6 keeps Shelah's (β, ε) ↦ χ_γ·β+ε re-indexing. This is correct but heavier than the single-coordinate route of C and D.
- The audit does not explicitly flag ⊞7's S∩δ error or the empty E_g (both are silently repaired).
- Minor issues of register: "to keep this section readable for undergraduates" (p. 25), and some promotional language ("landmark", "remarkably short").

**Score justification**
- **Readability 9:** best overall presentation and motivation, with figures and a table. Slightly verbose in places.
- **Mathematical Clarity 9:** precise definitions, correct dependency order, and well-signposted claims. Case 1 is somewhat heavy.
- **Correctness 8.5:** all core proofs and errata diagnoses are correct. Two small overclaims (♦* in L, Remark 5.9) and one unproved folklore step.
- **Mathematical Depth 8.5:** full fidelity to B, plus Kunen's theorem in general form, Prop 6.4 and (Dℓ)* failure. Uniformization is a black box. It does not settle the regimes it flags.
- **Grad Student Rec 9:** excellent, nearly tied with D. Its one false historical claim keeps it slightly behind.

#### Paper B (original)

**Strengths**
- **Original ideas.** The coding/join of χ counterexamples, the cofinality-trap level ε(∗), the pruning engine, and the reflection/SNR dichotomy are all deep and economical.
- **Correct headline results.** Claim 2.3(1),(2) are true with essentially local repairs.
- **Generality.** It formulates the theorem for general λ-complete filters.
- **Sharpness.** It identifies the correct directions in which the result is sharp (Claim 3.2, Obs. 3.4), and the open problems (Problem 1.4, Question 1.5) remain the right ones.

**Weaknesses / issues**
- **Structure:**
  - 2.5(1) uses 2.5(2) before proving it.
  - Historical prose is set inside definitions (Def 1.2, Problem 1.4).
  - Notation is heavily overloaded (f¹_{β,ε}, f²_{β,ζ}, ⊛/⊠/⊞/⊙ labels).
- **Gaps and errors in Claim 2.5 (pp. 5–9):**
  - ⊠4(f) is quantified over E′_ε instead of E_ε.
  - The range claim "into some ordinal < δ" is unjustified.
  - Typos: "⊞4(e)" for ⊠4(b); "part (2) of Theorem 2.3" for Claim 2.5(2).
  - In 2.5(3): ⊞5/⊞6 mismatch, E_g empty ("if α < λ"), ⊞7's impossible stationary subset of δ∩S, the χ_γ×χ_γ bound ignores κ, and "S′ … stationary subset of λ" should read "of δ".
- **General-filter conclusion (p. 5).** The general-filter form of 2.5(3) is unproved, and consistently false (C, Thm 5.3).
- **Obs 2.6 (p. 9).** The premise is garbled and no proof is given.
- **Claim 3.2 (p. 11).** "2^{ℵ_ℓ} = ℵ_ℓ" should be ℵ_{ℓ+1}; "(∗)" and "(∗∗)" are confused; P∗Q is treated as P×Q even when Q is a P-name.
- **Obs 3.4 (p. 12).** Clause (f) is false and contradicts the paper's own 2.3(1). Clause (e) has no proof, and the indicated Cohen-only proof is insufficient in some regime (C, Thm 6.8). Def 3.5(1) is missing its "sup".
- **Intro (p. 2).** "♦*_S holds in L for every regular uncountable κ" is false at ineffable cardinals.

**Score justification**
- **Readability 3:** dense, typo-laden, with forward references and minimal motivation.
- **Mathematical Clarity 3.5:** the proof architecture is recoverable only with effort, and there are several index and quantifier slips.
- **Correctness 5:** the main theorems are true and repairable, but there are several outright false or unproved statements (3.4(f), 2.5(3)-general, ♦* in L, Obs 2.6, 3.4(e)).
- **Mathematical Depth 7:** all the original content is here, but 2.6 and 3.4 are only sketched and the context is brief.
- **Grad Student Rec 3:** historically essential reading, but not a safe first source.

#### Paper C

**Strengths**
- **Shortest correct proofs of the core.** The abstract engine (Lemma 2.3, p. 6), the successor theorem (Thm 3.2, p. 7), and the dichotomy via one reader per stage (Lemma 4.3, Thm 4.4, p. 9).
- **Most complete audit (pp. 30–32), with concrete test cases.** It catches everything A and D catch, plus:
  - the empty E_g;
  - ⊞7's impossible S∩δ;
  - P∗Q vs P×Q for name-forcings;
  - ♦* failing in L at ineffables (p. 29);
  - the optimality of Remark 3.6 failing as printed;
  - a probable misplaced star in Sh:898, Claim 1.15(4) (I could not check this one).
- **Research-level additions:**
  - Thm 5.3: consistency refutation of the general-filter Claim 2.5(3).
  - Thm 6.2: ♦_S for every stationary set of the Cohen extension.
  - Thm 6.5: exact path-count criterion for the starred principles.
  - Lemma 6.6 and the block argument.
  - Thm 6.7: preparation forcing proving 3.4(e) and the corrected (f) at all successors.
  - Thm 6.8: a Mahlo-relative model where Add alone fails.
  - Thm 5.6: an independent proof of the uniformization forcing.
- **History (§7).** Accurate and current: Zeman, Gitik–Rinot, Ben-Neria–Garti–Hayut, Jensen–Kunen on ineffables.

**Weaknesses / issues**
- **Prose style.** Extremely compressed and literary ("Record a failure", "Count the losses", "Count the paths"). Long arguments are written as continuous prose with almost no displayed structure. Thm 5.6 (pp. 12–17) and Thm 6.8 (pp. 24–26) are close to unverifiable for non-experts, and I could check them only at the level of architecture.
- **Notation.** Non-standard terms (trials, fragments, readers, E^λ_κ, C_λ, r_G, U_{δ,t}) make cross-reading with B or the literature harder.
- **Compressed basic proofs.** Kunen's lemma (Lemma 1.10, p. 4) and the SNR equivalences (Lemma 4.2, p. 8) get only a few lines each.
- **External dependence.** Thm 5.3 depends on Shelah [Sh:186] as formulated in Rinot's survey. This is stated, but it remains an external input.
- **Balance.** Much of the length goes to original forcing work. A student learning the theorem gets little guidance through it.

**Score justification**
- **Readability 6:** elegant typesetting and a strong opening, but the friction is high.
- **Mathematical Clarity 6.5:** definitions are precise and the core proofs are clean abstractions, but the long proofs lack signposting and the notation drifts.
- **Correctness 8.5:** every claim I verified is correct, and its errata diagnoses are the most accurate and complete of the four. The score is held back only by the verification burden of three long new constructions.
- **Mathematical Depth 10:** it exceeds the original. It resolves both items D leaves open and the caveat A flags.
- **Grad Student Rec 6.5:** an outstanding advanced companion, but a poor first text.

#### Paper D

**Strengths**
- **Pedagogical order.** Kunen's lemma (Prop 2.17, p. 12) comes first as the template. The catching lemma (Lemma 2.19, p. 13) is accompanied by a sharpness example (Example 2.20). The engine (Thm 3.3, pp. 14–16) uses the clean "successful test sequence" device plus Claim 3.4, and the relaxation lemma (Lemma 2.11(b)) disposes of B's range problem.
- **Simpler dichotomy.** Thm 5.5 (pp. 19–21) uses a single decoded coordinate. Its repairs of ⊞5, ⊞6, ⊞7 are explicit and correct.
- **SNR facts proved.** All of B's SNR claims are proved (Lemma 5.3, Lemma 5.8, Prop 5.10), and the limits of the E = λ claim are documented (Remark 5.9).
- **♦* failure without submodels.** Thm 6.15 (p. 27) is proved by an elementary closed-family construction, and its side condition is honestly isolated (Remark 6.17).
- **Strong audit (pp. 29–33).** A concordance table, three substantive errata (E1–E3) correctly diagnosed, G-items for omitted verifications, and line-level misprints (T1–T15).
- **Honesty.** The unsettled regimes are listed explicitly (Problem 1.3, end of §A.2).
- **Survey.** Includes the post-922 developments: Komjáth, Rinot's ♣⁻, Zeman, Gitik–Rinot, Džamonja–Hamkins, Golshani.

**Weaknesses / issues**
- Remark 6.18 (p. 29): "(f) carries no information beyond (e)" ignores weakly inaccessible, non-strong-limit λ = λ^{<λ}.
- p. 3: (Dℓ)_S is described as allowing "|δ| guesses" (it allows <λ). Theorem D calls the tree condition "necessary", while Remark 6.19 says necessity is unverified.
- Lemma 5.8(b) (p. 22) uses a long "good function" induction where A's one-line h∘(enumeration of E) argument suffices.
- The counterexamples in Remarks 5.7 and 5.9 are sketches, and the one in Remark 5.9 uses a non-stationary S (acknowledged).
- It leaves open what C settles: the general-filter claim, and 3.4(e) beyond its side condition.
- Uniformization is a black box (Thm 6.10).

**Score justification**
- **Readability 9:** crisp, well-paced, with "Idea of the proof" subsections and helpful figures. Slightly less scaffolding than A.
- **Mathematical Clarity 9.5:** the best proof architecture and notation hygiene of the four (f^{[ε]}, ⊕ joins, approximation via f̄), with strict dependency order.
- **Correctness 9:** every proof I checked is correct and every errata diagnosis is accurate, with appropriate hedging. Only minor overstatements remain.
- **Mathematical Depth 8.5:** complete and faithful to B, with an excellent survey. Its forcing results are slightly less complete than A's and much less so than C's.
- **Grad Student Rec 9.5:** the best single version for learning the theorem, its proofs and its techniques accurately.
