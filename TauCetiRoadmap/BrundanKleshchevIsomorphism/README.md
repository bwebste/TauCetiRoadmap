# Roadmap: cyclotomic Hecke algebras and the Brundan–Kleshchev isomorphism

**Summary.** The Brundan–Kleshchev theorem gives two presentations of the same finite-dimensional
algebra. One uses Jucys–Murphy elements and braid generators for a cyclotomic Hecke algebra.
The other uses the residue idempotents, dots and crossings of a cyclotomic quiver Hecke (KLR)
algebra. The second presentation gives the Hecke algebra a grading and its Specht modules
homogeneous tableau bases.

Fix a field and a split monic cyclotomic polynomial. In the nondegenerate case require all roots
to be nonzero, fix a unit `ξ ≠ 1` and take the orbits under multiplication by `ξ`. In the degenerate
case take the orbits under addition of one. Give each orbit an arrow from a vertex to its
successor, and put the multiplicity of each root at its vertex. These data give the cyclotomic
KLR algebra for the **whole Hecke tower**. At the affine level one can instead prescribe any
finite set of allowed eigenvalues for *all* the Jucys–Murphy elements. Webster identifies that
completion with the dot completion of the KLR algebra of the induced quiver. In characteristic
zero the multiplicative comparison also identifies the formal deformations of the Hecke
parameter and of the cyclotomic roots.

AffineHeckePolynomialRepresentations supplies the Bernstein presentation and polynomial action,
KLRAlgebras supplies the quiver Hecke side, and TypeAHeckeAlgebras fixes the finite Hecke
generators and cell modules. HeisenbergCategories uses the affine and cyclotomic towers and
HeisenbergKacMoodyCategorification uses their cyclotomic comparison.

Layer 0 fixes the presentations and Layer 1 proves their basis theorems over coefficient rings.
Layer 2 compares the completions. Layer 3 passes to cyclotomic quotients and separates the
orbits. Layer 4 deforms the comparison and Layer 5 constructs the graded Specht modules.

## Conventions

- Write `σ(u) = ξu` in the nondegenerate case and `σ(u) = u+1` in the degenerate case. The
  quantum characteristic `e` is the order of `ξ ≠ 1`, or `char(k)` in the degenerate case,
  with `e = 0` for an infinite orbit. One orbit is indexed by `ℤ/eℤ` for `e > 0` and by `ℤ`
  for `e = 0`. An ordered multiset `(Q₁,…,Q_ℓ)` of roots defines
  `Λ = Σ_a Λ_(Q_a)`. An integral multicharge `κ` on one orbit gives `Q_a = σ^(κ_a)(u₀)`.
- Write `U` for the finite spectral set of a completion and `I` for the union of full orbits
  meeting the roots. On either induced quiver take the arrows `i → σ(i)` between its vertices.
  For `i ≠ j` use `Q_ij(a,b) = (b−a)^(#i→j) (a−b)^(#j→i)`, including both factors on a
  two-cycle. Use KLRAlgebras' equal-colour relation `ψ_r y_(r+1) − y_r ψ_r = 1` and degrees
  `0, 2, −a_(i_r,i_(r+1))` for idempotents, dots and crossings on a word. For infinite `I` work
  in the algebras `R(β)` of individual residue multiplicities, each of finite support.
- Number the Jucys–Murphy elements from `1`, with the cyclotomic relation on the first.
  In the nondegenerate algebra `(T_r−ξ)(T_r+1)=0`. Brundan–Kleshchev (BK) and Webster (W-GP)
  use different dot coordinates in this case. Use BK's homogeneous generators for the grading
  and Specht modules. Use the exponential coordinate for the formal deformation.

## Layer 0: affine and cyclotomic Hecke presentations (BK0)

### 0.1 Affine algebras and descent of the Bernstein presentation

Over a commutative ring `Z` present the degenerate affine Hecke algebra by commuting `x_r` and
Coxeter generators `s_r`, with `s_r x_(r+1) − x_r s_r = 1` and distant generators commuting.
For the nondegenerate algebra start over `A = ℤ[t,t⁻¹]` with commuting units `X_r`, the braid
and distant relations, `(T_r−t)(T_r+1)=0` and `T_r X_r T_r = t X_(r+1)`. Give both universal
properties and their scalar-extension maps.

Over `B = ℤ[v,v⁻¹]` via `t ↦ v²`, identify the latter presentation generator by generator
with AffineHeckePolynomialRepresentations' algebra, with `T_r = vU_r` and `X_r = θ_(-e_r)`
in its Bernstein coordinates. The extension `B = A ⊕ Av` is faithfully flat. The map from the
free `A`-module on `X^λ T_w` to the presented algebra becomes the supplier's basis isomorphism
over `B`, hence is an isomorphism over `A`. Base change gives the algebra and basis for **any**
unit `t = ξ` in `Z`. The finite generators agree with TypeAHeckeAlgebras' `g_r` after the same
scalar extension.

*Needs:* AffineHeckePolynomialRepresentations §§1.1–1.2; TypeAHeckeAlgebras §1.1; Mathlib
`FreeAlgebra`, `RingQuot` and faithfully flat base change.

### 0.2 Cyclotomic quotients

For monic `m ∈ Z[u]` of degree `ℓ` impose `m(x_1) = 0` or `m(X_1) = 0`. In the multiplicative
case require `m(0) ∈ Zˣ`. Give the quotient universal property and compatibility with scalar
extension. Set `H^m_0 = Z`.

*Needs:* §0.1.

**Check.** In rank one the algebra is `Z[u]/(m)`, with `u` a unit in the multiplicative case.
Over a field `m=(u−a)²` gives a nonzero square-zero element `u−a`.

## Layer 1: PBW bases and cyclotomic freeness (BK1)

Construct the faithful polynomial representations and PBW bases over every commutative
coefficient ring. On polynomials the degenerate generator acts by
`s_r^perm + (1−s_r^perm)/(x_(r+1)−x_r)`. For the nondegenerate case use the Laurent action of
AffineHeckePolynomialRepresentations §1.3. Prove faithfulness after specialization as well:
after inverting the coordinate differences the operators are triangular in permutations,
with leading coefficients products of non-zero-divisors. Distinct permutations act independently,
as can be checked on powers of a monomial with pairwise distinct exponents. Use the signed
polynomial module induced from `T_r ↦ −1` as well for Webster's intertwiner formulas.

Prove that `x^a s_w` or `X^a T_w`, with `0 ≤ a_r < ℓ` and `w ∈ S_n`, form a basis of
`H^m_n` of rank `ℓ^n n!` (Kleshchev, Theorem 7.5.6, and Ariki–Koike, Theorem 3.10).
For nonsplit `m`, descend this same basis from the finite free splitting algebra of the
universal monic polynomial, then specialize its coefficients to `Z`. Construct the maps
adjoining a last strand and the induction and restriction bimodules. The maps are injective
for positive level by the displayed basis. For `m = 1` every positive-rank quotient is zero.

Over a field where `m` splits, prove that the eigenvalues of the `r`-th Jucys–Murphy element
on the regular module lie in `{σ^a(Q_j) : |a| ≤ r−1}`. Start with a joint generalized
eigenspace over an algebraic closure. When adjacent entries are distinct and neither is
the other's successor, the rank-two Hecke intertwiner is invertible between that eigenspace
and the one with the entries exchanged. Move the `r`-th entry left until it reaches the
first position or meets an equal or neighbouring entry. In the first case it is a root of
`m`. In the second the bound follows by induction from that earlier position.

*Needs:* §§0.1–0.2; AffineHeckePolynomialRepresentations §1.3.

## Layer 2: eigenvalue idempotents and the completed isomorphism (BK2)

### 2.1 Spectral completion and generator maps

For finite `U ⊂ kˣ` (multiplicative) or `U ⊂ k` (additive), complete the affine algebra at the
central ideal of symmetric Laurent polynomials or symmetric polynomials vanishing on `U^n`.
Identify the completed polynomial subalgebra with the product of formal neighbourhoods of the
ordered tuples `𝐮 ∈ U^n`. Its orthogonal idempotents `e(𝐮)` project a finite-dimensional module
with spectrum in `U` onto its joint generalized eigenspaces. Complete each KLR block of the
induced quiver at the central character of zero dots, and take the product over blocks of height `n`.

Prove that these complete algebras are isomorphic. In the multiplicative case W-GP Theorem 3.10
sends `X_r e(𝐮) ↦ u_r b(y_r)e(𝐮)` for `b(y) ∈ 1+y+y²k[[y]]`. Use the normalized Hecke
intertwiners `Φ_r` of W-GP §3.3 on the signed polynomial module. On a word with adjacent
entries `i ≠ j`, `Φ_r` swaps the two variables and multiplies
on the **target** word `(…,j,i,…)` by `(X_r−ξX_(r+1))/(X_(r+1)−X_r)`. On equal entries it
multiplies `(s_r^perm−1)f` by the same quotient. After substitution the multiplier on the
swapped word is a unit times `y_r−y_(r+1)` for `j=ξi`, and is a unit for other distinct
entries. Divide out this indicated factor to obtain the unit relating `Φ_r` to the KLR
crossing. At equal entries use `ψ_r f=(f−s_r^perm f)/(y_(r+1)−y_r)`, which fixes the sign
of its unit. Give the inverse maps by inverting the crossing units and the coordinate
`b(y)−1` under composition. Identify the linear coordinate `b=1+y` with BK (4.21) by
`y_BK = 1−X_r/u_r = −y` on a word, translating
the crossing units as well. In the additive case send `x_r e(𝐮) ↦ (u_r+y_r)e(𝐮)` and use the
intertwiners of BK §§3.2–3.4. In both cases verify the dot and crossing relations on the completed
faithful polynomial representations, including repeated residues and the double edge.

*Needs:* Layer 1; KLRAlgebras §§1.1–1.3, Layer 2; Mathlib power series and adic completion.

**Check.** At equal residues `(ψ_1 y_2 − y_1 ψ_1)e(i,i)=e(i,i)`. On distinct vertices of
a two-cycle `ψ_1² e(i,j)=−(y_2−y_1)² e(i,j)`.

## Layer 3: the cyclotomic isomorphism (BK3)

### 3.1 The full cyclotomic quotient

Suppose `m` splits over `k`. By Layer 1 the finite set `U_n = {σ^a(Q_j) : |a| < n}`
suffices in §2.1 for the rank-`n` quotient. In each completed
summand `m(x_1)` or `m(X_1)` is a unit times `y_1^(m_(u₁))`, where `m_i` is the multiplicity
of `i`. Prove the BK isomorphism between `H^m_n` and the sum of `R^Λ(β)` over height `n` on
the orbit quiver `I`. Only finitely many summands are nonzero. The same residue bound on KLR
words follows by commuting a strand past nonadjacent colours using invertible crossings until
it meets an earlier equal or adjacent colour or reaches the cyclotomic relation. The cyclotomic
dots are nilpotent (BK Lemma 2.1), so both maps specialize to the ordinary finite-dimensional
quotients. For smaller `U`, identify the result with the summand cut out by the symmetric
spectral projector `Σ_(𝐮∈Uⁿ) e(𝐮)`. W-GP Proposition 5.7 identifies the Hecke presentation of
the cyclotomic corner and Theorem 5.9 compares the framed presentations.

*Needs:* §2.1; KLRAlgebras §6.2.

**Checks.** In the degenerate case over `ℚ`, `m(u)=u` gives `H^m_2=ℚ[S₂]`, with `x_1=0` and
`x_2=(12)`. Its two joint eigenvalue words are `(0,1)` and `(0,−1)`. The completion at
`U={0}` has zero cyclotomic quotient in rank two. In the nondegenerate case over `ℚ` with
`ξ=2` and `m(u)=u−1`, one has `X_1=1` and `X_2=T_1²/2`. The two characters have
`X_2=2` and `X_2=1/2`, so `U={1}` also misses the entire rank-two quotient.

### 3.2 Towers and separation of orbits

Show that §3.1 carries the sum of word idempotents at each residue multiplicity to its joint
spectral projector on the Hecke side. The nonzero projectors are the block idempotents by
Brundan's centre theorem in the degenerate case and Lyle–Mathas's block theorem in the
nondegenerate case (BK §§3.1, 4.1). Intertwine induction and restriction with adjoining and
removing a strand of specified colour. For distinct shift-orbits
`I_j` meeting the roots, write `Λ_j` for the restriction of `Λ`. Prove the graded Dipper–Mathas
Morita equivalence between `H^m_n` and `⊕_(Σn_j=n) ⊗_j H^(m_j)_(n_j)`, where `m_j` is the
factor of `m` with roots in `I_j`. Construct the full idempotent that groups strands by orbit.
Crossings between different orbits are invertible of degree zero.

Give the parameter-change isomorphism for reversing the sign of each single-edge polynomial,
as used in the categorical comparison. At fixed dot coordinates the two choices of
`Q_ij` differ by a minus sign on each single edge. Negate `ψ_r e(…,i,j,…)` in the forward
direction of those edges and leave the reverse crossings, double edges and equal colours
as they are. The two scalars on a single edge have product `−1`, giving precisely the
required quadratic and braid relations.

*Needs:* §3.1; KLRAlgebras Layer 3.

## Layer 4: the `h`-adic deformation (BK4)

In the nondegenerate case over a field of characteristic zero deform `ξ` to `ξ exp(h)`. For
distinct vertices deform the quadratic parameter to
`Q^h_ij(a,b)=(b−a−h)^(#i→j)(a−b−h)^(#j→i)` in the coordinates of §2.1. For `j=ξi` the
numerator of the intertwiner on the swapped word is `j(exp(y_r)−exp(y_(r+1)+h))`, a unit
times `y_r−y_(r+1)−h`. Complete simultaneously in `h` and at the spectra of §2.1.
Prove the `k[[h]]`-algebra isomorphism of W-GP Theorems 1.3 and 3.10 using
`X_r e(𝐮) ↦ u_r exp(y_r)e(𝐮)`, reducing to §2.1 with `b=exp` at `h=0`.

For an ordered root list use `k[[h,z₁,…,z_ℓ]]`. With that dot map, choose lifted Hecke roots
`Q_j exp(z_j)` and KLR relations `∏_(Q_j=i)(y_1−z_j)e(𝐢)=0` on `i₁=i`. Identify the two
ideals in the completed polynomial ring and deduce the deformed cyclotomic isomorphism of
W-GP Theorems 1.6 and 5.9 using the full rank-`n` spectral set of §3.1 in the special fibre.
Changing to Hecke roots `Q_j exp(−z_j)` changes the KLR factors to `y_1+z_j`.

*Needs:* §§2.1, 3.1; KLRAlgebras §§1.1–1.2.

**Checks.** On the rank-two character `T₁=ξ exp(h)`, `X₁=u`, `X₂=ξu exp(h)` with `ξ²≠1`,
the dot coordinates are `(0,h)` and the swapped word is absent. The relation for `ψ₁²`
therefore gives `Q^h_(u,ξu)(0,h)=0`. With one strand and one lifted root `Q exp(z)`, the ratio
of `Q exp(y)−Q exp(z)` to `y−z` has constant term `Q`, a unit.

## Layer 5: grading and Specht modules (BK5)

Construct the cyclotomic cellular basis in Tau Ceti's `CellularBasis` interface and its left
cell modules for the ordered root list.
Use the Dipper–James–Mathas row cellular convention and its degenerate counterpart, with
multipartition dominance and the anti-involution fixing the standard generators. In level
one the cell agrees with the Murphy cell of TypeAHeckeAlgebras. For `ξ=1` and `m(u)=u−a`,
identify `H^m_n` with `k[S_n]` by `s_r ↦ (r,r+1)` and `x_r ↦ a+Σ_(j<r)(j,r)`. Under this
identification the cell is the contragredient dual of James's row polytabloid module, including
in positive characteristic.

Transport the KLR grading of §3.1 using the BK generators. For a node in row `r`, column `c`,
component `j` use residue `σ^(c−r)(Q_j)`. Give each standard tableau `T` the degree obtained by
removing its last node `A` and adding the number of addable minus removable nodes of its residue
strictly below `A` in the current shape. Read all of component `j` above component `j+1`.
The empty tableau has degree zero. Prove that the BK–Wang basis vectors of these degrees are
homogeneous and that forgetting the grading recovers the cell module (Brundan–Kleshchev–Wang,
Theorems 4.2 and 4.10). For roots in different orbits, use §3.2: tableaux are shuffles of the
tableaux on the individual orbit subsequences, and the inter-orbit shuffles have degree zero.

*Needs:* §§3.1–3.2; Tau Ceti `CellularBasis`; TypeAHeckeAlgebras §§1.2, 1.4;
SymmetricGroupBlocks §§1.1, 1.5; FockSpacesAndUglovCanonicalBases §0.1.

**Check.** In level one, characteristic two, `m(u)=u`, the unique tableau of shape `(2)`
has degree one: the addable node `(2,1)` below `(1,2)` has the same residue. Its ungraded
module is one-dimensional and the transposition acts by one.

## Scope and ownership

This roadmap owns the degenerate affine presentation, the square-root-free nondegenerate
adapter, the cyclotomic Hecke tower, the spectral and deformed comparisons and the graded
Specht modules. HeisenbergKacMoodyCategorification §§4.2–4.3 proves the generalized cyclotomic
comparison over finite-dimensional local algebras and identifies its ordinary corner with §3.1.
SymmetricGroupBlocks owns modular block classification for symmetric groups.
TwoKacMoodyAlgebras supplies the 2-category used in the categorical
applications. Weighted and weighted-framed comparisons belong with WeightedKLRW and rational
Cherednik theory. [TwoKacMoodyAlgebras](https://github.com/TauCetiProject/TauCetiRoadmap/pull/4043)

## Exact supplier contracts

### From Mathlib

Use Mathlib's free algebras, quotient algebras, faithfully flat base change and adic completions.
The descent steps use bijectivity of a linear map after tensoring with a faithfully flat module.
[Mathlib's faithfully flat descent lemma](https://leanprover-community.github.io/mathlib4_docs/Mathlib/RingTheory/Flat/FaithfullyFlat/Basic.html#Module.FaithfullyFlat.lTensor_bijective_iff_bijective)

### From Tau Ceti

Use Tau Ceti's `TauCeti.CellularBasis` for the cyclotomic cellular structure of Layer 5.

### From AffineHeckePolynomialRepresentations

§§1.1–1.2 supply the generic Bernstein algebra over `ℤ[v,v⁻¹]` with its PBW basis. §1.3
supplies the integral Laurent action and generic faithfulness.

### From TypeAHeckeAlgebras

§1.1 supplies finite Hecke generators and reduced-word bases. §§1.2 and 1.4 supply the
level-one Murphy cell convention, including specialization at roots of unity.

### From KLRAlgebras

§§1.1–1.3 supply relations, grading and parameter changes. Layer 2 supplies the faithful
polynomial model and its basis, Layer 3 supplies induction and restriction, and §6.2 supplies
the ordinary cyclotomic quotients. Its supplier contract compares the existing cyclotomic KLR
formalization, including its parameter hypotheses. [categorification-lean](https://github.com/apellis/categorification-lean)

### From FockSpacesAndUglovCanonicalBases

§0.1 supplies multipartitions, nodes and residues on a charged orbit. For several orbits
the ordered parameters in Layer 5 determine the component's orbit as well as its residue.

### From SymmetricGroupBlocks

§§1.1 and 1.5 supply the integral polytabloid module and its dual-cell comparison.

## References

- S. Ariki and K. Koike, *A Hecke algebra of (ℤ/rℤ) ≀ Sₙ and construction of its irreducible
  representations*, Adv. Math. 106 (1994), 216–243, Theorem 3.10.
- A. Kleshchev, *Linear and Projective Representations of Symmetric Groups*, Cambridge University
  Press (2005), Theorem 7.5.6.
- J. Brundan, *Centers of degenerate cyclotomic Hecke algebras and parabolic category O*,
  Represent. Theory 12 (2008), 236–259, Theorem 1.
- S. Lyle and A. Mathas, *Blocks of cyclotomic Hecke algebras*, Adv. Math. 216 (2007), 854–878.
- J. Brundan and A. Kleshchev, *Blocks of cyclotomic Hecke algebras and Khovanov–Lauda algebras*,
  Invent. Math. 178 (2009), 451–484. [arXiv:0808.2032](https://arxiv.org/abs/0808.2032)
- B. Webster, *On graded presentations of Hecke algebras and their generalizations*, Algebr. Comb.
  3 (2020), 1–38. [doi:10.5802/alco.84](https://doi.org/10.5802/alco.84)
- R. Rouquier, *2-Kac–Moody algebras*, §§3.2.5–3.2.6. [arXiv:0812.5023](https://arxiv.org/abs/0812.5023)
- R. Dipper and A. Mathas, *Morita equivalences of Ariki–Koike algebras*, Math. Z. 240 (2002),
  579–610.
- J. Brundan, A. Kleshchev and W. Wang, *Graded Specht modules*, J. Reine Angew. Math. 655 (2011),
  61–87. [arXiv:0901.0218](https://arxiv.org/abs/0901.0218)
