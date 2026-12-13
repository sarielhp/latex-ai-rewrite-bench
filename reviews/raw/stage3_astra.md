# Comparative Mathematical Referee Report

I read all three manuscripts from beginning to end, inspecting the rendered PDFs directly, including their mathematical notation, figures, tables, appendices, and references.

The review evaluates the arguments in the three supplied manuscripts. In accordance with the restriction to the blind directory, I have not consulted external papers. Consequently, I distinguish mathematical verification of the arguments from independent bibliographical verification of the external theorems they invoke.

## 1. Summary Scores Table

| Version | Readability | Mathematical Clarity | Correctness | Mathematical Depth | Grad Student Rec | Mean | Final Rank |
|---|---:|---:|---:|---:|---:|---:|---:|
| Version X | 8.5 | 9 | 8 | 9.5 | 8.5 | **8.70** | 2 |
| Version Y | 8 | 8 | 9 | 10 | 7.5 | **8.50** | 3 |
| Version Z | 9 | 9.5 | 9 | 9.5 | 9.5 | **9.30** | 1 |

The means are unweighted arithmetic averages of the five scores.

**Principal conclusion:** Version Z is the strongest exposition. Version Y is considerably more mathematically robust than its compressed presentation might suggest. Version X contains valuable improvements, particularly in its explanations and diagrams, but its verification appendix expresses greater confidence than the mathematics of the rewrite warrants.

I found no decisive counterexample to the principal new forcing conclusions in any of the three manuscripts. I did find several false intermediate assertions, incomplete verifications, and avoidable losses of generality. Some occur in precisely those passages where the rewrites claim to have improved verification.

---

## 2. Final Ranking & Graduate Student Recommendation

### 1st — Version Z, 68 pages

The best combination of mathematical organization, precision, accessibility, and advanced proof architecture.

Its most impressive achievement is Section 10, which makes the uniformization iteration substantially easier to reconstruct independently. Section 15 similarly separates the various models, projections, countable codes, and fresh-subset arguments sufficiently well that a student can identify the purpose of each component.

Its principal shortcomings are the unnecessary GCH hypothesis in its main general-filter counterexample, a false unrestricted forcing-restriction lemma, and several smaller technical imprecisions.

### 2nd — Version X, 63 pages

A substantial pedagogical improvement over Y, particularly in the ZFC development, the motivation for forcing constructions, and the visual explanation of difficult arguments.

It also retains the attractive non-GCH formulation of the general-filter counterexample. However, it introduces several demonstrably false subsidiary assertions. The impossible bookkeeping bijection and erroneous maximal-antichain construction are especially unfortunate in a manuscript explicitly advertising mathematical verification.

### 3rd — Version Y, 33 pages

The strongest in mathematical economy and fidelity to the original research program. Much of its mathematics is excellent. Its third-place ranking reflects the requested educational purpose and the equal weighting of the five categories.

Its most difficult arguments require considerably more reconstruction by the reader. In particular, the extension from elementary forcing to the uniformization iteration and then to the Mitchell quotient is exceptionally rapid.

### Graduate student recommendation

**I recommend Version Z.**

A graduate student seeking mastery should be able to reconstruct the arguments, identify the exact induction hypotheses, and understand why each preservation argument works. Z best facilitates that process.

The expansion from 33 to 68 pages is justified. The additional pages devoted to the uniformization forcing and the Mitchell construction are especially valuable. Some introductory material could be shortened, but the resulting increase in length is a favorable trade.

I would nevertheless encourage the student to consult Y's Theorem 5.3 and original verification appendix alongside Z. They preserve aspects of the mathematical generality and source criticism that Z partially obscures.

---

# 3. Cross-Version Technical Audit

## 3.1. The ZFC core

### Extraction from fragments

The corresponding results are:

- **X:** Lemma 2.1, pp. 11–12.
- **Y:** Lemma 2.3, p. 6.
- **Z:** Lemma 4.1 and Claim 4.2, pp. 16–17.

All three give essentially sound proofs of the central extraction argument.

The critical point is that the strict loss of fragments occurs at a stage satisfying the newly selected failure condition. Given a failed trial \(i\), the argument establishes

\[
\mathcal F_\delta^{i+1}
\subsetneq
\mathcal F_\delta^i
\]

under the following conditions:

1. \(\delta\in S\cap B_i\).
2. \(\delta\) is closed under the missed target \(g_i\).
3. The surviving fragments have cofinal domain lengths.

The final coding argument produces a common \(\delta\) satisfying these requirements for every \(i<\theta\). The discarded fragments are distinct, contradicting the strict size bound.

All three correctly handle the possibility that the projected union fails to be a function into \(\delta\). They also correctly avoid assuming that \(\theta\) is regular.

**Z provides the best formulation.** Its Lemma 4.1 requires only

\[
\lambda^\theta=\lambda,
\]

where X and Y assume the stronger ambient arithmetic \(\lambda^{<\lambda}=\lambda\). The weaker assumption suffices for the coding performed in the proof.

Z's Example 4.4, p. 17, is also valuable. It demonstrates concretely why one cannot demand elimination everywhere following a failed trial.

Y's related example on p. 31 concerns the source's partial predictor. Z correctly adapts the example to its totalized predictor, where the zero target would otherwise be guessed everywhere. This is a useful clarification, although it should not be interpreted as showing that Y's original partial-predictor example is intrinsically false.

**Verdict:** Z has a modest mathematical advantage and a substantial explanatory advantage.

### Successor diamond

- **X:** Lemma 2.3, Theorem 2.5, Corollary 2.6, pp. 13–15.
- **Y:** Lemma 3.1, Theorem 3.2, Corollary 3.3, p. 7.
- **Z:** Lemma 5.1, Theorem 5.2, Claim 5.3, Corollary 5.4, pp. 18–20.

All three correctly derive the filter-relative successor theorem from

\[
\lambda=\chi^+=2^\chi.
\]

The two distinct cofinality cases are necessary, and the arguments correctly distinguish them. The simultaneous coding of failed thresholds establishes a **single threshold independent of the target**, which is the important quantifier issue.

The choice

\[
\nu=\max(\aleph_0,|t|),
\qquad
\theta=\nu^+
\]

provides the requisite strict size bound even when \(\chi\) is singular.

All three also correctly handle the vacuous \(\chi=\omega\) instance of the slice theorem and the separate nonvacuous whole-cardinal corollary for uncountable \(\chi\).

Z's Figure 4, p. 19, is particularly effective. It illustrates the arrival-time argument rather than merely displaying its conclusion.

X's Figure 2, p. 15, is attractive but schematic. One should remember that the region below \(\operatorname{cf}\chi\) can be empty among infinite regular cofinalities, and the region above it disappears when \(\chi\) is regular.

**Verdict:** All three proofs are sound. Z explains the two successive coding arguments most effectively.

### Strong non-reflection

- **X:** Section 3, pp. 15–20.
- **Y:** Section 4, pp. 8–10.
- **Z:** Section 6, pp. 20–23.

The central rank argument is correctly preserved throughout.

In particular, all three understand that the rank must be calculated using the nested families of **unprojected** fragments. The readers vary with \(i\), so the corresponding projected families are not generally nested.

The crucial implication has the form

\[
\beta\in H,\quad
\omega\leq\operatorname{cf}\beta<\kappa,\quad
h(\beta)\leq i
\quad\Longrightarrow\quad
\beta\in T_i(g_i).
\]

The proofs correctly restrict attention to points of smaller cofinality on a club below \(\delta\), and use uncountable cofinality when intersecting clubs.

All three also correctly distinguish

\[
\exists B\in D\ \forall\delta\in S\cap B
\]

from the stronger conclusion involving a club of \(\lambda\). The distinction is essential for general filters.

X's explicit construction for \(\kappa=\omega\), pp. 16–17, is especially good. Z's Proposition 6.3, p. 21, is more concise and equally satisfactory.

One small issue of attribution deserves mention. X's appendix, p. 59, describes the missing exclusion of zero in Y's formulation of Fodor's lemma as an error. Y, p. 3, already assumes \(f(\delta)<\delta\) throughout its domain. This hypothesis itself excludes zero. X's formulation is clearer, but the original assertion was valid.

**Verdict:** The three versions preserve the substantive ZFC results. X and Z provide better access to their internal structure.

---

## 3.2. Forcing primer and the general-filter counterexample

### The forcing primers

- **X:** Section 4, pp. 21–26.
- **Y:** Section 5.1, pp. 10–11, supplemented by later arguments.
- **Z:** Section 7, pp. 23–28.

Z has the best forcing primer. The organization into named results covering preservation, nice names, products, projections, stationary sets, and fresh subsets makes the later arguments easier to audit.

X is also useful, but two qualifications are necessary.

#### X's forcing-filter definition

On p. 21, X defines a forcing filter as upward closed and pairwise compatible. A forcing filter normally requires directedness within the filter.

Pairwise compatibility alone is insufficient. For example, the upward closure of two compatible, incomparable conditions in a finite Cohen forcing can omit every common strengthening.

Meeting every ground-model dense set restores the relevant directedness for generic filters, so this defect does not invalidate the subsequent generic-extension arguments. It is nevertheless an incorrect general definition.

#### X's nice-name counting bound

Lemma 4.3(iii), p. 23, asserts the general bound

\[
|\mathcal P(\nu)^{V[G]}|
\leq
\left(|\mathbb P|^{<\tau}\right)^\nu.
\]

As stated, this fails for the one-condition forcing, where the right-hand side is \(1\).

The standard repair is to use an infinite cardinal bounding the size of the forcing, as Z does in Lemma 7.6, pp. 25–26, or replace the base by \(\max(2,|\mathbb P|)\).

The numerical applications in X use sufficiently large forcings and survive this correction.

### The general-filter counterexample

- **X:** Lemma 5.1 and Theorem 5.2, pp. 26–28.
- **Y:** Theorem 5.3, pp. 11–12.
- **Z:** Lemmas 8.1–8.3, Fact 8.4, Theorem 8.5, Remark 8.6, pp. 29–31.

This is an important point on which the versions differ materially.

Y and X start with regular cardinals

\[
\omega<\kappa<\mu,\qquad
\neg\operatorname{SNR}(\mu,\kappa),
\]

without assuming GCH. They construct a strong limit singular \(\chi>\mu\) of cofinality \(\kappa\), arrange \(2^\chi=\chi^+\), add a nonreflecting stationary set, and destroy diamond on that set.

The initial forcing of partial maps from \(\lambda=\chi^+\) onto the old \(\mathcal P(\chi)\) is legitimate. Its \(<\lambda\)-closure preserves cardinals through \(\lambda\) and adds no subsets of \(\chi\).

**It need not preserve all larger cardinals.** Indeed, when the old \(2^\chi>\chi^+\), collapsing the former power-set cardinal is part of the construction.

Neither Y's Theorem 5.3 nor X's Theorem 5.2 requires preservation of every original cardinal, so this is not a defect in those statements.

Z's Theorem 8.5 instead assumes GCH and establishes the stronger preservation conclusion for an arbitrarily specified suitable \(\chi\).

This is a legitimate additional result. However, GCH is unnecessary for the original counterexample.

#### The external forcing input

Z, pp. 30–31 and 64, is more careful about the external theorem. It formulates the input using \(\chi\)-distributivity, the \(\chi^{++}\)-chain condition, stationarity preservation for \(T\), and failure of \(\diamondsuit_T\).

Y and X invoke a formulation already asserting preservation of sequences of length below \(\chi^+\).

Assuming Z's quoted distributivity hypothesis, the stronger sequence-preservation conclusion can be derived because \(\chi\) is singular. If \(f:\chi\to\mathrm{Ord}\) is new, choose a ground-model cofinal sequence

\[
\langle\chi_i:i<\operatorname{cf}\chi\rangle.
\]

Every \(f\restriction\chi_i\) is old. The sequence of these restrictions is itself old by distributivity, after coding its entries by ordinals. Hence \(f\) is old, a contradiction.

The usual chain-condition argument then covers the remaining higher cardinals and cofinalities.

Thus **Z supplies an important justification but overstates the need to change the hypotheses of the main theorem**. Remark 8.6(c) correctly acknowledges that the original non-GCH route works.

The optimal exposition would retain the original theorem, prove Z's preservation argument, and state the GCH version as a strengthened corollary.

The terminal-zero construction of the nonreflecting stationary set is correctly handled in all three versions. X and Z make its difference from ordinary closure particularly clear.

**Verdict:** Y and X retain the better main hypothesis. Z gives the best internal accounting of preservation.

---

## 3.3. Uniformization on \(S^{\omega_2}_{\omega_1}\)

This is the most revealing test of the rewrites.

- **X:** Lemmas 5.5–5.8 and Theorem 5.9, pp. 30–38.
- **Y:** Theorem 5.6, pp. 12–17.
- **Z:** Theorem 10.1 and its supporting lemmas, pp. 32–42.

### Mathematical architecture

All three retain the difficult construction:

1. Prepare \(\diamondsuit_{\omega_1}\).
2. Use an iteration of length \(\omega_3\) with supports of size at most \(\omega_1\).
3. Add ladders at coordinate zero.
4. Add uniformizers at positive coordinates.
5. Control dynamically appearing supports by diamond matrix guessing.
6. Repeat the construction through \(\omega\) rounds.
7. Obtain a dense presentation by determined conditions.
8. Establish the chain condition and schedule every coloring.

Z makes this architecture substantially easier to follow. In particular, separating Proposition 10.7, Lemma 10.8, Claims 10.9–10.12, and Lemmas 10.13–10.14 is excellent mathematical exposition.

### A genuine common error — unrestricted restriction of forcing

The following assertion occurs in all three versions:

- X, condition (I2), p. 31.
- Y, p. 13.
- Z, Lemma 10.4(d), p. 34.

Schematically, they assert

\[
p\Vdash_{\mathbb P_\alpha}\varphi
\quad\Longrightarrow\quad
p\restriction\beta\Vdash_{\mathbb P_\beta}\varphi
\]

whenever \(\varphi\) mentions only \(\mathbb P_\beta\)-names.

**This is false for arbitrary formulas.**

Consider the trivial initial forcing followed by a forcing adding a Cohen real. The assertion

\[
\exists x\subseteq\check\omega\;
\bigl(x\notin\check{\mathcal P(\omega)^V}\bigr)
\]

has exclusively ground-model parameters. It is forced by the longer forcing and false in the initial model.

Z's proof explicitly makes the invalid inference that because earlier names retain their values, arbitrary formulas involving them retain their truth.

The correct restriction principle applies to assertions absolute between the intermediate and final extensions, including the relevant equalities, ordinal decisions, and bounded comparisons of already interpreted objects.

Fortunately, the actual matrix and coordinate-decision arguments use precisely such assertions. With that restriction, the substantive construction survives.

This is the most important common correction that I would require before publication.

### Dynamic supports and matrix guessing

X, pp. 33–35, and Z, pp. 36–39, correctly expand the reasoning compressed into Y, pp. 14–15.

The essential observation is that the matrix need not be specified before the supports are constructed. In the ground model, after the recursion has produced the full active set \(F\), one codes a proposed matrix by permanent coordinate labels.

The continuity condition

\[
F_i=\bigcup_{j<i}F_j
\]

at limit stages makes the club-of-closure argument work. On that club, diamond guesses the necessary rectangles \(F_i\times i\).

Z's Claim 10.9 is probably the clearest individual statement of this argument. Its explicit labeling by the stage of first activation and position within the newly activated coordinates removes a potentially distracting coding question.

### Earlier inactive coordinates

Y, p. 14, compresses the consistency check for prescriptions. In particular, if an earlier matching condition occurs before the witness \(j\), the coordinate under consideration may not yet have been active.

The needed argument is

\[
l<j,\quad l\text{ agrees with }j\text{ through }\xi
\quad\Longrightarrow\quad
r_l(\xi)\subseteq r_j(\xi)
\]

under the appropriate common prefix.

The active string at step \(j\) then ends below \(x_j\leq x_k\), so the earlier inactive entry cannot conflict with the prescription at \(x_k\).

X, p. 34, and Z, Claim 10.10, pp. 37–38, explicitly supply this argument.

This is a genuine omitted verification in Y. The required invariant already appears there, so the mathematical repair is local.

### Validity at the new ladder endpoint

All three correctly impose the uniformization requirement at \(\beta=\gamma\) for a string of length \(\gamma\).

The important limit argument first fixes a matching active stage \(j\). For every \(k\geq j\), a later matching stage \(i>k\) gives

\[
s_{i,\xi}(x_k)=u^\xi_\delta(x_k).
\]

This proves agreement on a tail of the new ladder. Choosing a possibly different witness \(j\) for each \(k\) would not establish eventual agreement.

Y gives the correct fixed-witness argument on p. 15. X and Z explain it more fully. Here the rewrites improve exposition without correcting a failed proof.

### The \(\omega\)-round descent

This central argument is sound in all three versions.

After producing the descending sequence of rounds, the proof inducts on the coordinate \(\xi\), simultaneously for every round \(n\). Deciding row \(\xi\) of round \(n\) requires only rows

\[
\eta<\xi
\]

of round \(n+1\).

Therefore the unbounded round index creates no circularity. The strictly decreasing ordinal coordinate supplies well-foundedness.

The diagrams in Y, Figure 2, p. 16, X, Figure 5, p. 36, and Z, Figure 6, p. 40, are all useful. X's boxed diagram and caption are particularly effective.

Z's proof on pp. 39–40 should specify immediately that \(t\) is the **coordinatewise union** supplied by Lemma 10.6(c). An arbitrary lower bound can contain additional information and need not have the precise support or coordinate descriptions subsequently asserted. The intended choice is available and evident from the citation.

### A new error in X — impossible bookkeeping bijection

X, Theorem 5.9, p. 37, demands a bijection

\[
\Phi:\omega_3\setminus\{0\}
\longrightarrow
(\omega_3\setminus\{0\})\times\omega_3
\]

such that if \(\Phi(\xi)=(\gamma,\zeta)\), then \(\gamma<\xi\).

This is impossible already at \(\xi=1\). There is no positive \(\gamma<1\).

The parenthetical construction immediately following the assertion actually describes a valid injection of requests into sufficiently late stages, with spare stages receiving the zero coloring.

Y, pp. 16–17, correctly uses this latter scheduling procedure.

Z, Section 10.8, p. 41, gives a valid and particularly clean alternative by using a pairing function with first coordinate bounded by \(\xi\) and scheduling the request at stage \(\xi+1\).

This is a clear instance where a rewrite introduces a new false assertion into an originally workable argument.

### Dense size, chain condition, and the final Cohen reals

All three preserve the relevant local assumptions

\[
2^{\aleph_0}=\aleph_1,\qquad
2^{\aleph_1}=\aleph_2,\qquad
2^{\aleph_2}=\aleph_3.
\]

The determined-condition count, pressing-down argument on supports, and nice-name bookkeeping give the intended \(\omega_3\)-chain condition.

The passage from strict domination to failure of diamond and its preservation by \(\rho\)-cc forcing is especially well formulated in X, Lemma 5.4, pp. 29–30. X correctly recognizes that the separate high-cardinal preservation assumptions in Y's Lemma 5.5 and Z's Lemma 9.3 are redundant under their chain-condition hypothesis.

All three correctly localize the product argument for the final Cohen forcing to its fixed ground-model finite conditions.

**Verdict:** Z is the strongest account of the iteration. Y's construction is essentially sound but compressed. X provides several excellent expansions while introducing a genuine bookkeeping error.

---

## 3.4. The Cohen criterion and the club-shooting preparation

### Exact Cohen-extension criterion

- **X:** Theorem 6.6, pp. 42–43.
- **Y:** Theorem 6.5, p. 20.
- **Z:** Theorem 12.9, pp. 45–46.

All three preserve the exact characterization using accessible paths

\[
L_\delta=
\left\{
z\in{}^\delta 2:
\forall\alpha<\delta\
\exists\xi<\delta\
(z\restriction\alpha=s_\xi)
\right\}.
\]

After adding \(\lambda^+\) Cohen subsets of \(\lambda\), the two relevant equivalences are

\[
\diamondsuit_S^*
\iff
\{\delta\in S':|L_\delta|>|\delta|\}
\text{ is nonstationary},
\]

and

\[
(D\ell)^*_S
\iff
\{\delta\in S':|L_\delta|=\lambda\}
\text{ is nonstationary}.
\]

The sufficiency proofs are straightforward and correct.

For necessity, all three correctly localize the candidate lists and the stationary set to a bounded intermediate extension, choose a fresh coordinate, and construct a binary tree of conditions whose distinct paths produce distinct restrictions at the same \(\delta\).

X has the cleanest necessity argument. It uses binary strings directly on the fresh coordinate, avoiding the auxiliary parity convention needed in Y and Z.

One notational issue in Z, p. 44, deserves correction. The “number of ones” in a block \(1^\xi0\) must mean the **ordinal order type** of the run of ones. Its cardinality would fail to distinguish, for example, \(\omega\) and \(\omega+1\). The intended meaning is apparent from the next sentence.

The separation example in X, Example 6.9, Y, Section 6.5, and Z, Example 13.4, is mathematically persuasive. It correctly distinguishes the printed unstarred conclusion from the starred correction even under the permitted alternative preservation-preserving forcings.

Z, p. 49, additionally makes explicit the corresponding counterexample to the purported successor equivalence between \((D\ell)^*_S\) and ordinary diamond.

### Tree powers and full slices

X, Lemma 6.7 and Proposition 6.8, pp. 43–44, Y, Section 6.4, p. 21, and Z, Section 13, pp. 46–48, correctly distinguish:

- Producing a suitable \(\delta\) inside an arbitrary club.
- Producing paths at every appropriate \(\delta\) on a club.
- Producing a conclusion for an arbitrary stationary subset.

The distinction is essential to the purpose of the subsequent Mitchell construction.

The block embeddings and prefix-index closure arguments are valid. Z's Figure 8, p. 47, gives the best visualization of the coded tree.

### Club-shooting preparation

- **X:** Theorem 6.10, pp. 45–47.
- **Y:** Theorem 6.7, pp. 22–23.
- **Z:** Theorem 14.2, pp. 49–50.

This is one of the technically strongest contributions of all three manuscripts.

The forcing shoots a club through

\[
\Gamma=
\{\delta<\lambda:
\operatorname{cf}\delta\notin K
\text{ or }|L_\delta|=\lambda\}.
\]

The central difficulty is that arbitrary unions of short descending chains need not be conditions. The proofs correctly replace a naive closure claim with a simultaneous construction ensuring that the relevant limit points belong to \(\Gamma\).

For every relevant limit \(j\leq\nu\), the construction chooses a tree \(T_j\) and a cofinal sequence \(a_j\). At every active stage it saves enough information to ensure both:

- Disjointness of future coding blocks.
- Accessibility of every proper prefix of each coded branch at the eventual limit.

The bounds are legitimate because there are fewer than \(\lambda\) active tasks, each involving fewer than \(\lambda\) nodes and prefixes, and \(\lambda\) is regular.

Importantly, the argument includes the terminal limit \(j=\nu\). It also handles singular \(\nu\).

I found **no substantive gap in Y's preparation forcing**. Its proof is compressed, but the simultaneous task construction and saved bounds are already there.

X gives the best expansion of this proof. Figure 7, p. 47, directly explains the relationship between reserved blocks and future maxima. Z supplies an equally sound proof with less visual support.

All three correctly recognize that the preparation can destroy the stationarity of an old stationary set. This is entirely compatible with the theorem's universal assertion about stationary sets in the final extension.

**Verdict:** All three preserve the full result. X is marginally the best exposition of this particular construction.

---

## 3.5. The Mitchell/Mahlo counterexample

- **X:** Section 7, particularly Lemmas 7.2–7.5, pp. 48–54.
- **Y:** Theorem 6.8, pp. 24–27.
- **Z:** Section 15, particularly Claims 15.14–15.15, pp. 51–59.

This is the most delicate forcing argument in the manuscripts.

### Countable codes and absoluteness

All three use the correct underlying strategy. The countably closed forcing adding subsets of \(\omega_1\) introduces no new countable sequences of ordinals. Countable codes for the relevant Cohen names can therefore be computed in the original universe.

Z is particularly strong here. Definition 15.3 and Lemma 15.4, pp. 52–53, specify the codes, their validity conditions, and a compatibility-based test for forced inclusion.

This eliminates much of the ambiguity in Y's compressed treatment on p. 25.

### A new mathematical error in X's product projection

X, Lemma 7.3(i), p. 50, asserts that a finite Cohen condition \(p'\restriction\alpha\), together with the singleton conditions flipping its individual bits, forms a finite maximal antichain.

This is false.

If the stem specifies two coordinates \(a,b\), the singleton conditions

\[
\{(a,1-p'(a))\}
\quad\text{and}\quad
\{(b,1-p'(b))\}
\]

are compatible.

The displayed family is predense, but it is not an antichain.

The intended conditional mixing is valid. One can partition according to all assignments on the finite domain of the stem, or use the first coordinate of disagreement to construct a genuine antichain.

Y and Z avoid this false claim.

### Quotient forcing and compatibility reflection

The critical issue is whether the map from the original quotient to the partially evaluated tail forcing both lifts extensions and reflects compatibility.

Y, p. 26, says to use the previous names off the selected finite prefix stem. For one condition, the intended construction is clear. For two quotient conditions, there may be two different previous names.

This is an actual ambiguity in the proof as written.

Nevertheless, the mathematical problem is local. Once the new forcing condition strengthens the chosen Cohen stem, comparisons with the old names are required only on that stem. Off the stem, any globally valid default suffices.

X and Z correctly choose the empty partial function as the default.

Z, Claim 15.14, p. 57, gives the strongest argument:

1. Obtain a name for the proposed common tail extension.
2. Cover its support by a countable ground-model set \(D\).
3. Include both previous tail supports in \(D\).
4. Force all required comparisons simultaneously by one finite stem \(s\).
5. Mix with the empty map off that stem.
6. Take a common extension of all required initial quotient conditions inside the initial generic filter.

This establishes a common lift. Claim 15.15 then correctly reconstructs the quotient generic from the image generic using compatibility reflection.

X, Lemma 7.5, pp. 52–53, gives essentially the same repair but introduces a small support-management problem. It defines \(\dot\tau_\alpha\) only for \(\alpha\in I\), then uses those names on a potentially larger set

\[
J=I\cup
\bigl((\operatorname{supp}q_1\cup
\operatorname{supp}q_2)\setminus(\nu+1)\bigr).
\]

One should enlarge \(I\) before defining the names, exactly as Z does.

### A qualification to Z's projection claim

Z calls the map in Claim 15.14 a projection **onto** \(\mathbb M^*\).

Its proof establishes the projection property in the sense of Definition 7.12, together with compatibility reflection. These suffice for the forcing equivalence.

Literal surjectivity on the presented conditions is another matter.

A partially evaluated old condition retains a ground-model tail domain. A condition of \(\mathbb M^*\) can have a new countable domain coded by the newly added Cohen real. Under Z's explicit domain-inclusion ordering, such a condition need not itself be the image of an old condition.

The lift can enlarge the domain to a ground-model countable cover. Consequently, the proof establishes a **dense range**, which is sufficient.

This is a technical overstatement in Z. It does not undermine the reconstruction of the generic extension.

### The quotient lemma itself

Z's Lemmas 7.13 and 15.8, pp. 27 and 54, together cover both directions of the quotient construction.

X's Lemma 4.7, pp. 24–25, proves genericity of the projected filter and the converse construction of a generic upstairs from a quotient generic. Its stated clauses do not directly establish the other direction used later, namely that an existing upstairs generic is quotient-generic over the projected extension.

This is a standard fact, and X's later argument can be completed. Z's explicit inclusion of both directions makes it the better reference.

### Hamkins's Key Lemma and fresh subsets

All three understand the crucial ordering of the forcings.

The relevant tower has the structure

\[
N_\nu
\subseteq W
\subseteq W[c_\nu]
\subseteq W[c_\nu][L_T]
\subseteq W[c_\nu][L_T][L_C].
\]

The arguments establish successively:

- No fresh subset from the remaining ground-model \(\mathbb H\)-rows, using the square chain condition.
- No fresh subset from one Cohen real followed by the countably closed term forcing, using Hamkins's Key Lemma.
- No fresh subset from the remaining Cohen rows, using the chain condition of their square.

The proof that the term order remains countably closed in \(W[c_\nu]\) is indispensable. Closure in the smaller model alone would be insufficient.

Z, p. 58, explains the transfer correctly using equality of the relevant countable sequences and countable coding. X, p. 53, also supplies the correct argument. Y states the requisite reasoning on p. 26, although very rapidly.

Finally, all three obtain the proper smallness estimate for the accessible families at old inaccessibles:

\[
|L_\nu|\leq\aleph_1
\]

in the collapsed extension, while the ground-model binary tree has \(\aleph_2\) branches. This distinction between the two trees is mathematically central.

**Verdict:** Z provides the best overall Mitchell proof. X correctly identifies and repairs Y's off-stem ambiguity, but introduces additional errors in the surrounding machinery. Y's construction remains credible after the local elaborations.

---

## 3.6. Figures, notation, pacing, and audit quality

### Figures and typography

**Version X** has the richest visual treatment of the principal proof mechanisms. Particularly useful are:

- Figure 3, p. 19, illustrating the reflection-rank contradiction.
- Figure 5, p. 36, illustrating coordinate descent.
- Figure 7, p. 47, illustrating simultaneous tree embedding.
- Figure 8, p. 52, displaying the forcing tower.

Its typography is generally excellent. Its main stylistic weakness is overemphasis, including frequent exclamation marks and repeated declarations that steps are completely verified.

**Version Y** has three economical figures. They are well placed and readable, but the two most technically demanding constructions would benefit from additional diagrams.

**Version Z** has the best balance of formal structure and illustration. Figure 2, p. 14, is an excellent summary of the guessing principles. Figure 5, p. 35, makes the ladder extension rule approachable. Figure 9, p. 56, presents the forcing tower compactly.

Z could improve Figure 1, p. 5, by distinguishing thematic progression from strict logical dependency. For instance, the full Mitchell construction does not logically depend on proving the club preparation theorem.

### Notation

X improves the distinction between coded targets, generic filters, sets of good ordinals, and the Mahlo cardinal. Its use of the actual \(\omega_1,\omega_2,\omega_3\) throughout the iteration is helpful.

Z is more systematic within individual arguments. Its notation for intermediate models and explicitly determined conditions is especially successful.

Y's notation is usually efficient locally, but the reuse of \(K,G,D,H\) across sections increases the cost of returning to earlier arguments.

### Verification appendices

Y, pp. 30–32, has an unusually valuable verification appendix. It connects particular source claims to concrete mathematical defects and supplies local tests of disputed inferences.

X, pp. 59–62, gives a useful correspondence table, but several claims of complete verification are too strong. Its referencing of internal source directories and filenames is also less suitable for a finished independent exposition.

Z, pp. 63–66, has the most useful combined verification appendix. Its distinction between inherited observations and separately checked statements is good scholarly practice.

Two historical qualifications remain:

- X and Y discuss eventual starred results and finite-exception ordinary diamond results separately. Z's description on p. 66 of what it has corrected compresses that distinction too aggressively.
- Z's main historical discussion does not retain Y's finite-exception ordinary diamond result as prominently. The relevant observation survives in the appendix, but the comparative presentation loses some mathematical information.

These issues affect fidelity and audit quality more than the principal mathematics.

---

# 4. Detailed Per-Version Reviews

## Version X

### Strengths

- Excellent expansion of the elementary combinatorial foundations.
- Effective explanations of fragment elimination and the two cofinality cases.
- Particularly strong exposition of the non-reflection rank argument.
- Preserves the original non-GCH general-filter counterexample.
- Gives an effective visual explanation of the preparation forcing.
- Correctly identifies the need for simultaneous compatibility lifting in the Mitchell quotient.
- Simplifies the Cohen criterion by using a binary coordinate directly.

### Weaknesses and issues

1. **Incorrect general definition of forcing filter**, p. 21. Pairwise compatibility does not imply directedness within the filter.

2. **Incorrect unrestricted nice-name bound**, Lemma 4.3(iii), p. 23. The trivial forcing supplies a counterexample.

3. **Incomplete coverage of the quotient theorem**, Lemma 4.7, pp. 24–25. The direction needed for an existing upstairs generic should be proved explicitly.

4. **False unrestricted restriction-of-forcing assertion**, (I2), p. 31.

5. **Impossible bookkeeping bijection**, Theorem 5.9, p. 37. The suggested scheduling method is valid after dropping the bijection requirement.

6. **False finite maximal-antichain assertion**, Lemma 7.3(i), p. 50.

7. **Support mismatch in the simultaneous lifting proof**, Lemma 7.5, pp. 52–53.

8. **Overconfident verification claims**, Appendix A, pp. 59–62. Some corrections are stylistic clarifications, and several newly introduced defects escaped the audit.

### Score justification

| Category | Score | Justification |
|---|---:|---|
| Readability | 8.5 | Excellent visual design and motivation, diminished somewhat by repetition and emphatic prose. |
| Mathematical Clarity | 9 | Strong organization and explicit proof invariants. Several exceptionally helpful diagrams. |
| Correctness | 8 | Principal conclusions appear recoverable, but the rewrite introduces multiple false subsidiary assertions. |
| Mathematical Depth | 9.5 | Preserves essentially all central constructions and the important non-GCH counterexample. |
| Grad Student Rec | 8.5 | A strong teaching manuscript after the identified corrections. Less suitable as an unquestioned mathematical reference. |

**Overall assessment:** An impressive educational rewrite that needs another technical proofreading pass, particularly in Sections 4, 5.3, and 7.

---

## Version Y

### Strengths

- Remarkable mathematical density for 33 pages.
- Preserves the sharp original consistency hypotheses.
- The central ZFC arguments are efficient and mathematically mature.
- The uniformization construction contains the necessary core invariants and the correct coordinate descent.
- The exact Cohen criterion and preparation forcing are exceptionally substantive.
- The verification appendix provides valuable concrete tests of the source's arguments.
- Its distinctions between the existence of a suitable forcing and the success of a particular proposed forcing are excellent.

### Weaknesses and issues

1. **Very rapid introduction to forcing**, Section 5.1, pp. 10–11. The later chapters demand substantially more forcing knowledge than the preliminary account teaches.

2. **Compressed application of an external forcing theorem**, Theorem 5.3, pp. 11–12. The preservation argument at a singular cardinal should be included explicitly.

3. **False unrestricted forcing-restriction assertion**, p. 13. The intended applications require a narrower, valid principle.

4. **Incomplete discussion of inactive coordinates**, p. 14. The case of a matching entry preceding activation should explicitly invoke the previous extension invariant.

5. **Insufficient modularization of Theorem 5.6**, pp. 12–17. Multiple sophisticated inductions and different uses of countable closure are contained in a single extended proof.

6. **Ambiguous instruction for simultaneous quotient lifting**, p. 26. Choosing the empty map outside the common stem would remove the ambiguity.

7. **Steep learning curve in the Mitchell section**, pp. 24–27. The proof of countable-code absoluteness, quotient equivalence, and preservation of countable closure deserves named intermediate results.

### Score justification

| Category | Score | Justification |
|---|---:|---|
| Readability | 8 | Concise, purposeful prose and excellent economy. Its density becomes demanding in the forcing sections. |
| Mathematical Clarity | 8 | Clear central ideas, but the advanced arguments place a substantial reconstruction burden on the reader. |
| Correctness | 9 | Mathematically strong overall. The identified omissions are mostly local and repairable, with one important overgeneralized forcing assertion. |
| Mathematical Depth | 10 | The complete research program, including sharp hypotheses, independent constructions, and detailed source criticism. |
| Grad Student Rec | 7.5 | Valuable for an advanced student already comfortable with forcing. Less effective as a first systematic introduction to these particular constructions. |

**Overall assessment:** A serious and mathematically ambitious research exposition. Its principal weakness is pedagogical compression. It remains the best concise reference among the three.

---

## Version Z

### Strengths

- The strongest overall organizational design.
- A genuinely useful introduction and reading guide.
- The weakest sufficient arithmetic hypothesis in the extraction lemma.
- Excellent separation of the coding argument, uniform threshold selection, and extraction.
- The best organized forcing primer.
- Outstanding modularization of the uniformization forcing.
- Explicit examination of previously inactive coordinates and the fixed-witness requirement at the ladder endpoint.
- Correct bookkeeping using successor stages.
- The clearest formal development of countable codes and simultaneous quotient lifting.
- A particularly useful account of the role of the intermediate models in preserving the term forcing's countable closure.

### Weaknesses and issues

1. **Unnecessary GCH assumption in the principal counterexample**, Theorem 8.5, p. 30. Remark 8.6(c) recovers the original route, but the main theorem should retain it.

2. **False forcing-restriction lemma**, Lemma 10.4(d), p. 34. This is more consequential pedagogically because the false generalization is isolated as a reusable formal lemma.

3. **Ambiguous choice of the final lower bound**, Lemma 10.13, pp. 39–40. The proof should explicitly choose the coordinatewise union before using its exact support and entries.

4. **Ordinal block-length terminology**, p. 44. Replace “number of ones” by “order type of the run of ones.”

5. **Overstatement of literal surjectivity**, Claim 15.14, p. 57. The proof establishes a projection with dense range and compatibility reflection, which is exactly what is needed.

6. **Minor loss of historical completeness**, Sections 16.1–16.2 and Appendix A.4, pp. 59–60 and 66. The finite-exception ordinary diamond comparison should be restored explicitly alongside the eventual starred result.

7. **Some introductory expansion could be compressed.** The three-page contents and portions of Sections 2–3 are useful for navigation and review, but a graduate student can comfortably skim them.

### Score justification

| Category | Score | Justification |
|---|---:|---|
| Readability | 9 | Consistently clear explanations, strong pacing, and effective visual presentation. |
| Mathematical Clarity | 9.5 | Best proof decomposition, dependency management, and organization of intermediate forcing models. |
| Correctness | 9 | Strong substantive verification, especially in the most difficult constructions. A few formal assertions require correction. |
| Mathematical Depth | 9.5 | Retains all principal constructions and strengthens the extraction lemma, with a modest loss in the main formulation of the filter result. |
| Grad Student Rec | 9.5 | The best manuscript for learning, reconstructing, and independently verifying the complete mathematical development. |

**Overall assessment:** The best foundation for a definitive edition. Its remaining corrections are relatively localized and do not require restructuring the principal proofs.

---

## Final referee judgment

The three manuscripts demonstrate that successful mathematical rewriting requires more than expanding compressed arguments. It also requires preserving the exact scope of established statements and resisting the temptation to elevate an informal principle into an unjustifiably general lemma.

Version Y supplies the strongest original mathematical foundation. Version X makes several difficult arguments substantially more accessible. **Version Z most successfully combines mathematical substance with teachable proof architecture.**

For a definitive edition, I would adopt Z as the base manuscript, restore Y's non-GCH counterexample as the principal theorem, incorporate X's direct binary proof of the Cohen criterion and its simultaneous-block diagram, and correct the forcing-restriction and quotient-surjectivity assertions.

**Final ranking: Z > X > Y.**

**Single graduate student recommendation: Version Z.**