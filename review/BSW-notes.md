# Questions on the Brundan–Savage–Webster papers

These are the questions to compare with an independent reading of the drafts. Section numbers below refer to the linked editions.

## The degree-zero part of the unit

**[proved]** Take the purely even algebra $A=k[\epsilon]/(\epsilon^2)$ over a field of characteristic zero, with $\deg\epsilon=2$, $\operatorname{tr}(\epsilon)=1$ and $\operatorname{tr}(1)=0$. Here $d=1$ and the cocenter is $A$. By (7.1), for $r\geq1$ the free generators $e_r(1)$ and $e_r(\epsilon)$ have degrees $2(r-1)$ and $2r$. The empty matching in Theorem 7.2 and Corollary 7.3 therefore gives

$$
\operatorname{End}(\mathbf 1)_0=k[e_1(1)].
$$

The proof of Lemma 10.1 identifies this degree-zero algebra with $k$. The unit is indecomposable because its degree-zero endomorphism ring has only trivial idempotents. That ring is nonlocal since both $e_1(1)$ and $1-e_1(1)$ are nonunits. This refutes the degree-zero calculation and rules out the local-endomorphism-ring formulation of Krull–Schmidt here. The Grothendieck-ring and coproduct statements of Theorems 10.5–10.6 require a separate argument. [Foundations, corrected v3, §§7 and 10](https://arxiv.org/pdf/2007.01642v3) · [HeisenbergCategories §5.3](../TauCetiRoadmap/HeisenbergCategories/README.md#53-graded-categorification-and-coproduct)

**[plausible]** For nonnegative charge, filter the words $F^mE^n$ of fixed $n-m$ by length. In the longest-word corner, quotient by maps through shorter words. The candidate basis consists of the all-propagating diagrams with right-hand bubbles. The expected quotient is the tensor product of the two affine wreath algebras for $A^{\mathrm{op}}$ and $A$ with $\mathrm{Sym}(A)$. Its degree-zero part retains the polynomial algebra on the degree-zero cocenter alongside the two finite wreath algebras. Three steps would settle the proposed argument.

1. **[unknown]** Identify the ideal of diagrams factoring through shorter words and verify a degree-preserving multiplicative lift of the quotient into the longest-word corner. In the ordinary proof of Theorem 7.1, the displayed lift adds the shorter-word idempotent $e$. The formula needs an additive, multiplicative extension. A multiplicative linear section into the corner gives a unital section after adjoining external units.
2. **[unknown]** Prove split exactness for graded projectives along this filtration. With split semisimple $A_0$, the degree-zero calculation reduces to projectives over polynomial rings over split matrix blocks. Lift the projectives with their shifts using the nonnegative grading. The resulting graded additive basis is also needed in the argument for the ungraded algebra map of Lemma 10.2.
3. **[unknown]** Corollary 10.4 gives a split map whose complement has zero class after forgetting integer degree. Such a complement evaluates to zero in each finite-dimensional tower test by additivity of dimension. Do the generic two-tower tests used for Theorem 7.2 jointly detect its identity on arbitrary mixed summands?

**[unknown]** The question for Alistair is whether these steps close the proof, or whether another argument establishes the additive basis and detects the complement. [Foundations, v3, §§6–7 and 10](https://arxiv.org/pdf/2007.01642v3) · [The degenerate Heisenberg category and its Grothendieck ring, v3, Theorems 2.2 and 7.1](https://arxiv.org/pdf/1812.03255v3)

**[checked]** The split hypothesis matters for the proposed indexing by multipartitions. If $L/k$ is a separable quadratic field extension in characteristic zero, then $L\otimes_k L\cong L\times L$. The swap fixes the first factor and acts by Galois conjugation on the second. Hence $\mathrm{Wr}_2(L)\cong L\times L\times M_2(k)$ has three simple components. There are two partitions of two for the single simple $L$-module. [HeisenbergCategories §5.1](../TauCetiRoadmap/HeisenbergCategories/README.md#51-the-lattice-heisenberg-algebra)

## Quantum towers and bubble signs

**[checked]** In (6.1) the constant term of the tower polynomial equals the square of the scalar parameter. Thus the two-tower construction uses $f(0)=u^2 1$, $g(0)=v^2 1$ and $t=u/v$. The sentence after (8.13) instead takes the trace of the constant term. For the dual numbers above, $f(w)=w+1$ allows $u=1$ and gives $\operatorname{tr}(f(0))=0$. The second tower in (8.14) should use $g$ over $A_R^{\mathrm{op}}$. The journal proofs already have the opposite algebra, but still display $f$ on both towers. [Quantum Frobenius, v1, §§6 and 8](https://arxiv.org/pdf/2009.06690v1) · [Journal article](https://doi.org/10.1016/j.jpaa.2021.106792)

**[checked]** The first tensor factor in v1 (9.6)–(9.7) has the wrong boundary sign at $r=0$. The revised manuscript and journal proofs already change both signs in that factor. The remaining convention check is to recover the trace at index zero and the ordinary bubble map at $A=k$. The degenerate comparison is (7.4) of *Foundations* against (5.22) of the ordinary paper. For the Cartan pairing compare *Foundations* (9.5) with (9.6) and (9.8). The charge-one dual-numbers commutator in the roadmap is $q+q^{-1}$. [Quantum Heisenberg, corrected v3, (3.7)–(3.9)](https://arxiv.org/pdf/1812.04779v3) · [HeisenbergCategories §§3.3 and 5.1](../TauCetiRoadmap/HeisenbergCategories/README.md#33-basis-theorems)

## Two checks on the bridge

- **[checked] Restriction on rational representations.** In the normalization where the upward dot on $V\otimes-$ is the tensor Casimir $\Omega$, its downward mate on $V^*\otimes-$ is $-\Omega-n$. For $GL_1$ in characteristic five, $E_0k_0=k_1$, so its adjoint satisfies $F_0k_1=k_0$. Compare the restriction residues in Lemmas 6.1 and 6.4 with Theorem 6.3. [Update, §§5–6](https://arxiv.org/pdf/2508.14378v1) · [Bridge §6.2](../TauCetiRoadmap/HeisenbergKacMoodyCategorification/README.md#62-rational-representations-of-gl_n)
- **[checked] Uniqueness of residue factors.** Over $k[\epsilon]/(\epsilon^2)$ the factors $1+\epsilon/u$ and $1-\epsilon/u$ multiply to one. Assigning the second to residue one puts its pole at $-1$ in the translated coordinate. Its expansion at infinity still has the form in Lemma 7.5. Requiring the numerator and denominator of each local factor to reduce to powers of its own coordinate excludes this assignment. [Update, Lemma 7.5 and Theorem 7.7](https://arxiv.org/pdf/2508.14378v1) · [Bridge §3.2](../TauCetiRoadmap/HeisenbergKacMoodyCategorification/README.md#32-recovering-each-coloured-bubble-series)
