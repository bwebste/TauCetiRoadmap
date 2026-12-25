# Roadmap: from Heisenberg to Kac–Moody categorification

**Summary.** Take a degenerate or quantum Heisenberg action on a locally finite abelian or Schurian
category over a field `k`. Suppose its simple objects have endomorphism algebra `k` and its
spectrum lies in `k`, as is automatic over an algebraically closed field. Then the action gives a
type `A` Kac–Moody action. The dot on the
creation functor `E` determines the Dynkin diagram. Its eigenvalues occur in orbits under addition
by one, or multiplication by `q²` in the quantum case. Its generalized eigenspaces give the
Chevalley functors `E_i`, their adjoints give `F_i`, and the action of closed diagrams determines
the weight subcategories. The resulting dots are nilpotent on finitely generated objects. The
formulas also determine the second adjunction and recover its bubble series one eigenvalue at a time.

The two actions have isomorphic generalized cyclotomic quotients. Over a finite-dimensional
commutative local algebra, a pair of monic polynomials specifies the Heisenberg quotient. Factoring
their reductions by eigenvalue and lifting the factors gives the Kac–Moody quotient. In the quantum
case the constant terms are units and one specifies a square root of their ratio. Setting the second
polynomial equal to `1` recovers the cyclotomic Hecke–KLR isomorphism. Conversely a nilpotent
action for this Dynkin diagram gives a Heisenberg action when its weight categories have common
central charge and finitely many colours act on each finitely generated object. The quantum
normalization requires a compatible central square root.

For symmetric groups and cyclotomic Hecke algebras this gives the branching crystal on simple
modules, with induction raising a lowest-weight vector. For symmetric groups the Schur functor
identifies it with Kleshchev's modular branching rule on James's labels. For rational representations of `GL_n` in
every characteristic and, in positive characteristic, for its Frobenius kernels, the simple-module crystals are described by
tensor products of explicit crystals on the integers and on the integers modulo `p^r`.

HeisenbergCategories supplies the Heisenberg presentations and quotients.
TwoKacMoodyAlgebras supplies the Kac–Moody 2-category, and AbelianKacMoodyCategorifications
supplies its abelian actions, crystals and universal quotients. CyclotomicHeckeAlgebras
supplies the affine and cyclotomic comparisons on strands. FockSpacesAndUglovCanonicalBases
provides the multipartition model for the branching crystals.

Layer 0 lifts polynomial factorizations. Layer 1 splits the functors and weights. Layer 2 constructs
the induced action (Theorem A). Layer 3 computes the second adjunction and bubble series. Layer 4
identifies the quotients (Theorem B). Layer 5 constructs the converse action. Layer 6 computes the
symmetric-group, general-linear-group, Frobenius-kernel and cyclotomic Hecke examples.

## Conventions

- **Field and parameters.** `k` is a field and `κ ∈ ℤ` is the central charge.
  In the degenerate case `z = 0`. In the quantum case choose `q ∈ kˣ` with `z = q − q⁻¹ ≠ 0` and use
  HeisenbergCategories' category over `k[t,t⁻¹]`, regarded as `k`-linear. Its action specifies a unit
  `t_R` of the centre of the module category commuting with `E` and `F`.
- **Splitting.** Every categorification `R` below satisfies two hypotheses, both automatic when `k`
  is algebraically closed:
  - every irreducible `L` has `End(L) = k`, as AbelianKacMoodyCategorifications requires;
  - `R` has **spectrum in `k`**: on each finitely generated `V`, the dots on `EV` and `FV` have all
    their eigenvalues in `k`, so `m_V` and `n_V` (§1.1) split over `k`.

  BSW-HKM assumes `k` algebraically closed (§2). It uses this for Schur's lemma (§2.2), for
  `Z/J = k` in its Hensel lemma (§2.4), and tacitly for roots of minimal polynomials and for the
  square roots in its Theorem 5.22. Here:
  - Layer 0 holds for any residue field.
  - Layers 4–5 keep `Z/J = k` and prove Theorem B by extending scalars to `k̄`.
  - Layer 5 states the square roots it needs.
- **Shifts.** Write `i^± = i ± 1` in the degenerate case and `i^± = q^(±2)i` in the quantum case.
  A shift-stable `I`, contained in `kˣ` in the quantum case, has arrows `i → i⁺`. Write `p` for
  `char(k)` in the degenerate case and for the multiplicative order of `q²` in the quantum case,
  using `p = 0` for infinite order. Each component is a doubly infinite chain when `p = 0` and a
  cycle of length `p ≥ 2` otherwise. Use the Cartan matrix, KLR parameters and weight lattice
  `X = ⊕_i ℤΛ_i` for this quiver in AbelianKacMoodyCategorifications. The notation `sl′_I` uses the
  derived affine algebra on a finite cycle.
- **Presentations.** BSW-HKM denotes Brundan–Savage–Webster, *Heisenberg and Kac–Moody
  categorification*. BSW-up denotes their *An update on Heisenberg and Kac–Moody categorification*.
  A Heisenberg categorification is a locally finite abelian or Schurian `k`-linear category `R`
  with a strict `k`-linear monoidal functor `Heis_κ → End_k(R)`. Use the short presentations,
  including the additional quantum relation after BSW-HKM (3.34). Use the BSW-up §2 normalization
  of the Kac–Moody leftward adjunction on every weight lattice. Throughout, `O_V` is the **monic**
  counterclockwise Heisenberg bubble series of BSW-HKM (4.10). In the update's diagram conventions
  its two unscaled oriented series are `O_V` and `−O_V⁻¹` in the degenerate case, and
  `t_V z⁻¹ O_V` and `−t_V⁻¹ z⁻¹ O_V⁻¹` in the quantum case.

## Layer 0: Hensel's lemma for monic polynomials (HKC0)

Let `Z` be a finite-dimensional commutative local `k`-algebra with maximal ideal `J`. Its residue
field `Z/J` is a finite extension of `k`. The lemmas below hold for any such `Z`; Layers 4–5 use
them with `Z/J = k`.

- **Lemma** (BSW-HKM Lemma 2.2). Let `I ⊂ Z` be an ideal with `I² = 0` and `Z̄ = Z/I`. (1) A lift
  `f̂` of a monic `f̄ ∈ Z̄[u]` factors uniquely as `f q` with `f` a monic lift of the same degree and
  `q ∈ 1 + I[u]`. (2) A coprime monic factorization `f̄ = ḡ h̄` lifts to `f = g h` with `g, h`
  monic. (3) This lift is unique.
- **Corollaries** (BSW-HKM Corollaries 2.3, 2.4). Coprime monic factorizations over `Z/J` lift
  uniquely to monic factorizations over `Z`. Suppose the reduction `f̄` splits over `k`, with
  `i ∈ k` a root of multiplicity `p_i`. Then there are unique monic `f_i(u) ∈ u^(p_i) + J[u]` with
  `f(u) = Π_i f_i(u − i)`.

For the coprime factorization step apply `Ideal.existsUnique_monic_mul_eq` from
`TauCeti.RingTheory.Henselian.Factorization` to the nilpotent ideal. For a unit `c ∈ Zˣ` and
`2 ∈ kˣ`, use `TauCeti.HenselianLocalRing.exists_pow_eq_of_residue_pow_eq` at exponent two to
lift a prescribed residue square root. Two lifts `a,b` agree since `a+b` is a unit and
`(a+b)(a−b)=0`. [Mathlib's Henselian local rings](https://leanprover-community.github.io/mathlib4_docs/Mathlib/RingTheory/Henselian.html#HenselianLocalRing)

*Needs:* Mathlib `Polynomial`, `IsCoprime`, `HenselianLocalRing` and Artinian local rings;
Tau Ceti `Ideal.existsUnique_monic_mul_eq` and `TauCeti.HenselianLocalRing.exists_pow_eq_of_residue_pow_eq`.

**Check.** For `Z = k[ε]/(ε²)` and `f(u) = u² − ε`, the reduction is `u²` with the single root
`0`, so `f_0(u) = u² − ε`. A factorization of `u² − ε` into linear factors over `Z` would need a
square root of `ε`, which `Z` lacks.

## Layer 1: eigenfunctors, spectrum and weights (HKC1)

### 1.1 Eigenfunctors and power-series dots

Let `R` be a Heisenberg categorification of central charge `κ`. Its functors `E,F` are biadjoint and
hence sweet. For finitely generated `V`, let `m_V(u), n_V(u)` be the monic minimal polynomials of
the dots on `EV, FV`, with minimal polynomial `1` on the zero object. Use the Chinese remainder
idempotents to construct the generalized eigenspaces `E_i V, F_i V`, their inclusions and
projections, both induced adjunctions and the projected crossings (BSW-HKM §4.1). On a Schurian
object extend the construction along the directed union of its finitely generated subobjects.

Evaluate any series in `k[[x_1−i_1,…,x_d−i_d]]` on a word of projected strands, first on finitely
generated objects, where a finite truncation suffices, then by naturality on all objects.
Prove BSW-HKM Lemmas 4.1–4.2. A crossing vanishes between different multisets of two eigenvalues.
For `i ≠ j` the two dot differences in (4.7)–(4.8) that have nonzero constant terms in the
indicated expansions are units.

*Needs:* HeisenbergCategories §§1.1–1.2, Layer 2; AbelianKacMoodyCategorifications §§0.1–0.2.

### 1.2 Bubbles, spectrum and weight spaces

For any `V` the coefficients of `O_V(u)` lie in `Z(End V)`. If a monic `f(u)` with coefficients in
that centre kills the dot on `EV`, then `g(u) = O_V(u) f(u)` is monic of degree `deg f + κ`
and kills the dot on `FV`. Prove the dual implication and, in the quantum case, `f(0) = t_V²g(0)`.
For a simple `L` this gives `O_L = n_L/m_L`. For any simple subquotient `K` of `E_i L` the bubble
slide gives `O_K(u) = O_L(u)(u−i)²/((u−i⁺)(u−i⁻))` (BSW-HKM Lemmas 4.3–4.5).

The spectrum `I = {i : E_i ≠ 0} = {i : F_i ≠ 0}` is the union of the roots of `m_L` over all
simples. It is closed under `i ↦ i^±`, and every quantum eigenvalue is a unit (BSW-HKM Lemma 4.6).
Define `ε_i(L), φ_i(L)` to be the multiplicities of `i` in `m_L, n_L`, respectively. Then
`⟨h_i,wt(L)⟩ = ord_i O_L = φ_i(L)−ε_i(L)`. Define `R_λ` by requiring every simple subquotient
to have weight `λ`. Distinct weights give distinct central characters, so
`R = ⊕_λ R_λ` in the locally finite abelian case and `R = ∏_λ R_λ` in the Schurian case.
The functors `E_i,F_i` shift the weight by `+α_i,−α_i` (BSW-HKM (4.13)–(4.14), Lemma 4.7).

*Needs:* §1.1; HeisenbergCategories §1.2, Layer 2; AbelianKacMoodyCategorifications §0.2.

**Check.** At the vacuum of the symmetric-group tower, `E L(∅) = k` with dot zero and
`F L(∅) = 0`. Thus `m_∅ = u`, `n_∅ = 1` and `O_∅ = u⁻¹`, giving `wt(∅) = −Λ_0`.

## Layer 2: Theorem A (HKC2)

### 2.1 The inversion maps

For `i ≠ j` the sideways crossings give inverse isomorphisms `E_i F_j ≅ F_j E_i`. For
`h = ⟨h_i,λ⟩ ≤ 0`, the matrix of BSW-HKM (4.15), formed from the projected crossing and coloured
cups, is an isomorphism `E_i F_i|_(R_λ) ⊕ Id^(⊕(−h)) ≅ F_i E_i|_(R_λ)`. Reduce the verification to
simples using sweetness and the Chinese remainder idempotents of the dot algebras acting on `EL`
and `FL`. For `h ≥ 0` the cap matrix gives `E_i F_i|_(R_λ) ≅ F_i E_i|_(R_λ) ⊕ Id^(⊕h)`.
Deduce it at `−λ` in the opposite category through the Heisenberg symmetry `Ω`, inverting the
quantum parameter `t` (BSW-HKM Lemmas 4.8–4.10).

*Needs:* §§1.1–1.2; HeisenbergCategories §1.2, Layer 2; AbelianKacMoodyCategorifications §0.2.

### 2.2 The induced action and the inverse generator formulas

**Theorem A** (BSW-HKM Theorem 4.11, BSW-up Theorems 4.2 and 8.2). There is a unique
2-representation with weight categories `R_λ`, Chevalley functors `E_i,F_i`, and the prescribed
formulas for the upward dots and crossings and rightward cup and cap. On an upward `i`-strand the
KLR dot is `x−i` in the degenerate case and `x/i−1` in the quantum case. Use the normalization of
crossings in the stated theorems, including equal colours and the two-cycle case. Verify the KLR
relations in the completions and the inversion relations using §2.1. Rearrange the same formulas
to express the Heisenberg generators on the projected strands in terms of the Kac–Moody generators,
as in BSW-HKM Theorem 5.22.

The dots on finitely generated objects are nilpotent and each such object uses finitely many
colours. The functors and the functions `ε_i,φ_i,wt` of the induced categorification agree with
Layer 1. For an irreducible `L` the maps `k[u]/(m_L) → End(EL)` and `k[u]/(n_L) → End(FL)` are
isomorphisms (BSW-HKM Remark 5.4). In a Schurian category the sums of eigenfunctors on arbitrary
objects are evaluated in each idempotent component, using the adjunctions.

*Needs:* §2.1; CyclotomicHeckeAlgebras §§1.1, 1.8; TwoKacMoodyAlgebras §§1.2–1.4, §3.1;
AbelianKacMoodyCategorifications §§1.1–1.2, §2.1.

### 2.3 Computing the spectrum from a generator

If `P` is finitely generated and the words in `E,F` applied to `P` form a generating family, then
`I` is the union of the shift-orbits of the roots of **both** `m_P` and `n_P`. Once Theorem A is
available, any colour outside those orbits commutes past the generating words in the other colours
and kills `P`. This proves the degenerate generator test of BSW-up Lemma 5.1 and its quantum
counterpart.

*Needs:* §2.2.

## Layer 3: the second adjunction and bubbles (HKC3)

### 3.1 Leftward caps, cups and crossings

Construct the internal bubbles of BSW-up §§7–8. Use the projected-crossing identities of BSW-up
Lemma 4.1 with `R(x,y) = 1−(x−y)⁻²` on the indicated distinct-eigenvalue components. The
Heisenberg leftward cap and cup between colours `i,j` vanish unless `i=j`. On the diagonal they
are the Kac–Moody cap and cup composed with the internal bubbles as in (7.9) and (8.27).
Prove these formulas and the product formulas (7.10) and (8.28) for the two oriented bubble series,
including their scalar factors (BSW-up Theorems 7.1 and 8.3). Prove that the two internal bubbles
of Corollary 7.3 are inverses and derive the leftward crossing formulas (7.29)–(7.30) of
Corollary 7.2 in the degenerate case. In the quantum case obtain the rotated crossings by taking
mates using the two adjunctions.

*Needs:* §2.2; AbelianKacMoodyCategorifications §1.2.

### 3.2 Recovering each coloured bubble series

Let `Z` be as in Layer 0 and `J` its maximal ideal. For a ratio of monic polynomials over `Z` whose
reductions split, prove the unique factorization into finitely many translated factors `A_i(u−i)`
supported at their respective residue roots. Here `A_i(v)` is a quotient of monic polynomials
reducing to powers of `v`, with the difference of their degrees equal to `h_i`, the zero or pole
order of the *reduced ratio* at `i`. In particular `A_i(v) ∈ v^h_i (1 + v⁻¹J[v⁻¹])`. Factor the
numerator and denominator by Layer 0 and use the disjoint poles to prove uniqueness, successively
modulo the powers of `J`. A factor with `h_i=0` can still carry a nontrivial nilpotent coefficient.
This class of factors is smaller than the one in BSW-up Lemma 7.5, which asks only for the
expansion `v^h_i(1+v⁻¹J⟦v⁻¹⟧)` at infinity. Uniqueness fails in that larger class (see the
Check), and the series recovered below lie in the smaller one.

On each finitely generated indecomposable `V ∈ R_λ` take `Z = Z(End V)`. The normalized
Heisenberg series is rational and each coloured series has poles only at the origin of its own
dot coordinate, since a power of the nilpotent coloured dot is an annihilator. Recover each
coloured series by the preceding factorization, with `h_i = ⟨h_i,λ⟩`. In the quantum case use the
coordinate `u/i−1` and the leading factor `i^h_i` from (8.28). Extend the identities to the centre
of `R_λ` by direct sums and filtered colimits (BSW-up Lemmas 7.5–7.6 and Theorem 7.7).

*Needs:* §3.1; Layer 0; AbelianKacMoodyCategorifications §§0.1–0.2, §1.2.

**Check.** In `k[ε]/(ε²)` the two factors `1+ε/u` and `1−ε/u` multiply to one. Calling the second
one `A_1(u−1)` would give `A_1(v)=1−ε/(v+1)`, which has its pole at `v=−1`. Its expansion at
infinity alone would fail to distinguish this spurious factorization from the two unit factors.

## Layer 4: Theorem B (HKC4)

### 4.1 Matching the cyclotomic data and the vacuum

Fix a finite-dimensional commutative local `k`-algebra `Z` with residue field `Z/J = k`, and monic
`m,n ∈ Z[u]` whose reductions `m̄, n̄ ∈ k[u]` split over `k`. With a larger residue field the
quotients below can have simple objects whose endomorphism algebra is bigger than `k`. For
example, take `k=ℝ`, `Z=ℂ` and `m=n=1`: the only simple object is the vacuum, with endomorphism
algebra `ℂ`. The central
charge is the integer `κ = deg n − deg m`. In the quantum case `m(0),n(0)` are units and the data
include `t ∈ Zˣ` with `t² = m(0)/n(0)`. A chosen residue square root lifts uniquely if `2 ∈ kˣ`.

Let `I` be the union of the shift-orbits of the roots of `m̄, n̄`. Their multiplicities `a_i,b_i`
give `μ = Σ a_i Λ_i` and `ν = Σ b_i Λ_i`. In the degenerate case factor
`m(u) = ∏_i μ_i(u−i)` and `n(u) = ∏_i ν_i(u−i)`. In the quantum case the factors are
`i^a_i μ_i(u/i−1)` and `i^b_i ν_i(u/i−1)`. The factors `μ_i(v),ν_i(v)` are monic lifts of
`v^a_i,v^b_i` (BSW-HKM (5.29)–(5.30)).

In the category of locally finite-dimensional right `H_Z(m|n)`-modules, the vacuum
`P = 1_∅ H_Z(m|n)` has normalized bubble series `n/m`, lies in **weight** `ν−μ`, and generates
under words in `E,F`. Its spectrum under those words is `I`. Prove
`End(E_i P) ≅ Z[v]/(μ_i)`, `End(F_i P) ≅ Z[v]/(ν_i)` and `O_(P,i) = ν_i/μ_i` by the cyclotomic
corner maps, Chinese remainders and the bubble identities (BSW-HKM Lemmas 5.17–5.18).

*Needs:* Layer 0; §§2.2–2.3, §3.2; HeisenbergCategories §§4.1–4.2.

**Check.** In characteristic two take `Z=k[ε]/(ε²)`, `m=u−(1+ε)` and `n=1`. Their constant terms
are units. Every square in `Z` belongs to `k`, so this pair admits no quantum parameter `t` in `Z`.

### 4.2 The isomorphism of generalized cyclotomic quotients

Refine the local units of `H_Z(m|n)` by splitting each word in `E,F` into words in the generalized
eigenfunctors, with `GP` of weight `ν−μ+wt(G)`. **Theorem B** (BSW-HKM Theorem 5.19). There is
a unique isomorphism of locally unital `Z`-algebras `θ : H_Z(μ|ν) → H_Z(m|n)` carrying each word
idempotent to the corresponding refined idempotent and acting on upward dots and crossings and
rightward cups and caps by Theorem A. Construct it by the universal property at `P`. For the
corner on all upward words of length `d`, prove surjectivity using the inverse generator formulas.
Compare the Kac–Moody upper dimension bound with the exact Heisenberg dimension
`(deg m)^d d! dim_k Z` to get injectivity there. Extend to mixed words by biadjunction and the
inversion isomorphisms. Restriction along `θ` is a strongly equivariant equivalence on the
locally finite-dimensional module categories (BSW-HKM Corollary 5.20).

When `k` is not algebraically closed, define `θ` over `Z` by the same generator formulas. Their
coefficients lie in `Z` because the roots lie in `k` and the Hensel factors of Layer 0 are defined
over `Z`. Then prove that `θ ⊗_k k̄` is the isomorphism above for `Z ⊗_k k̄`, which is local with
residue field `k̄`. An algebra map that becomes bijective after the faithfully flat extension
`k → k̄` is bijective. This avoids applying Theorem A to the module category of `H_Z(m|n)` before
its simple objects are known to split.

*Needs:* §4.1; §2.2; AbelianKacMoodyCategorifications §3.2; HeisenbergCategories §4.2.

### 4.3 The ordinary cyclotomic corner

For the constant polynomial `n(u)=1` take the corner on `E^d` in §4.2. This gives
`H^μ_d(Z) ≅ H^m_d(Z)` (BSW-HKM Remark 5.21). For `Z=k` compare the cyclotomic Brundan–Kleshchev
isomorphism after matching the additive or multiplicative dot coordinate on each summand and
translating the KLR polynomials. On a single edge the two `Q_ij` differ by a sign. With fixed dot
coordinates negate the forward crossing on each single edge, keeping its reverse fixed. For all
pairs, including two-cycles, use the normalized crossing units of the two presentations. Compare
both maps on the residue idempotents and generators and prove compatibility with the strand
embedding from `d` to `d+1`.

*Needs:* §4.2; CyclotomicHeckeAlgebras §§0.5, 1.3–1.4, 1.8–1.9; KLRAlgebras §1.3.

**Check.** With `m=u`, `n=1`, `Z=k` in the degenerate case, `μ=Λ_0`, `ν=0` and `κ=−1`.
In rank two both corners have dimension two and the Hecke corner is `kS_2`.

## Layer 5: Kac–Moody to Heisenberg (HKC5)

Let `I` be closed under the shifts, with `0 ∉ I` in the quantum case. Let `(R_λ)` be a nilpotent
locally finite abelian or Schurian action of `sl′_I` with finitely many colours acting on each
finitely generated object and `Σ_i ⟨h_i,λ⟩ = κ` whenever `R_λ ≠ 0`.
Form `R = ⊕_λ R_λ` in the locally finite abelian case and `R = ∏_λ R_λ` in the Schurian
case. For a finitely generated indecomposable `V ∈ R_λ`, multiply its normalized coloured bubble
series in the coordinates of §4.1, with the indicated leading factors. Write the resulting monic
rational function as `ñ_V(u)/m̃_V(u)`, with the model polynomials `m̃_V, ñ_V` formed below. They
need not be the minimal polynomials `m_V, n_V` of §1.1. In the Check below, `FP=0` but `ñ_P` has
degree one.

In the quantum case the action also needs the central parameter.
- **The central unit.** For finitely generated `V ∈ R_λ` put
  `c_V = ∏_i i^(−⟨h_i,λ⟩) A_(V,i)(−1)⁻¹`, over the finitely many colours acting on `V`. Here
  `A_(V,i)(v)` is the coloured series in the coordinate `v=u/i−1`. It is a ratio of monic
  polynomials whose denominator reduces to a power of `v`: a power of the nilpotent dot kills
  `E_iV` and `F_iV`, and the Kac–Moody bubble–dot relations (AbelianKacMoodyCategorifications
  §1.2) turn the annihilators into numerator and denominator, as in §3.2. So its value at `v=−1`
  is a unit. On an indecomposable `V` this is `c_V = m̃_V(0)/ñ_V(0)`. For naturality along a
  morphism, clear denominators by common powers on source and target, over the union of their
  colour supports with unit factors outside each, apply naturality of the coefficients and
  evaluate at `−1`. The `c_V` extend to a central unit `c` of `R`, by filtered colimits in the
  Schurian case.
- **Compatibility.** `c E_i = E_i c` as an identity over `End(E_iV)`, not only on simple
  subquotients. The Kac–Moody bubble slides, multiplied over the colours as in BSW-up (8.28),
  give the product of coloured series on `E_iV` as that on `V` times
  `(u−X)²/((u−q²X)(u−q⁻²X))`, with `X=i(1+y)` the actual dot on the `i`-strand. At `u=0` this
  is `1`. For `F_i` take the mate of `cE_i=E_ic` through the rightward unit and counit. The
  residue of `c` on `R_λ` is `∏_i (−i)^(−⟨h_i,λ⟩)`; the character `λ ↦ ∏_i (−i)^(−⟨h_i,λ⟩)` sends
  every simple root to `1` (count a repeated neighbour twice in a two-cycle), so it depends only
  on the coset `λ+Q`.
- **The square root.** The converse takes as data a central automorphism `t_R` of the identity,
  commuting with `E_i,F_i`, with `t_R²=c`. One exists when `2 ∈ kˣ` and the residue on each
  coset `λ+Q` meeting the support is a square in `k`: choose a square root `s ∈ kˣ` of it. On each finitely generated object
  write `c=s²(1+N)` with `N` nilpotent and put `t=s·√(1+N)`, the binomial series truncated at a
  joint nilpotence bound. This is natural, also between different indecomposables, and commutes
  with `E_i,F_i` because `c` does. Different `t_R` can give the same Kac–Moody action, and a
  given `t_R` need not be of this form. For example, take the charge-zero action with `E=F=0`
  on two copies of `Vec`, both of weight zero. Then `c=1`, and `t_R` may be `1` on one copy and
  `−1` on the other. In characteristic two `t_R` need not exist (Check).

**Theorem** (BSW-HKM Theorem 5.22). There is a unique Heisenberg action with this normalization,
`E = ⊕_i E_i`, `F = ⊕_i F_i`, and the prescribed generator formulas. On the `i`-summand the
Heisenberg dot is `i+y` or `i(1+y)` respectively. For a Schurian category the sums exist on each
finitely generated object. On an arbitrary object, test their local finite-dimensionality by
adjunction against finitely generated projectives and extend by filtered colimits.
Verify the defining relations on cyclic examples, as in the proof of BSW-HKM Theorem 5.22. For a
finitely generated indecomposable `V ∈ R_λ`:
- Let `μ_i(v) = v^(a_i)`, where `a_i` is the nilpotency degree of the dot on `E_iV`.
- Put `ν_i = A_(V,i) μ_i`. It is monic by the Kac–Moody bubble–dot relations.
- Let `Z` be the subalgebra of the centre of `End V` generated by the coefficients of the `ν_i`
  and, in the quantum case, by `t_R(V)^(±1)`.
  - Each generator comes from an endomorphism of the identity functor. So it acts on each
    isotypic part of the head of `V` by a scalar.
  - These scalars agree, since the centre of `End V` is local and its image in the endomorphisms
    of the head has no nontrivial idempotents.
  - So each generator is a scalar plus an element of the radical, and `Z` is local with
    `Z/J = k`. The whole centre of `End V` can have a larger residue field, as for the
    Kronecker quiver over `ℝ` (AbelianKacMoodyCategorifications, Conventions).
- Form the model polynomials `m̃_V, ñ_V ∈ Z[u]` from the `μ_i, ν_i` as in §4.1.

`R` is only `k`-linear, so define the functor on the word category by evaluation:
- a word `G` goes to `GV`;
- a diagram `α` goes to `α_V`;
- `α ⊗ z` goes to `α_V ∘ G(z)`.

Naturality of `α` makes this compatible with composition. The generators of BSW-HKM (5.7) act on
`V` by zero, so the functor factors through `H_Z(μ|ν)`, as in the universal property of
AbelianKacMoodyCategorifications §3.2. Compose it with the inverse of Theorem B for
`H_Z(m̃_V|ñ_V)`. In the quantum case give the model the parameter `t = t_R(V)`. It lies in `Zˣ`
and `t_R(V)² = c_V = m̃_V(0)/ñ_V(0)`, so it is an admissible parameter in every characteristic. As
`t_R` commutes with `E_i,F_i`, it acts on each word applied to `V` as that word applied to
`t_R(V)`, which is how `t` acts on the model. The relations hold in the model, hence on `V`.
Then prove the product formulas for the bubbles. The short presentation uses only upward dots and
crossings, rightward cups and caps and `t`. With these, the dot coordinates and `t_R` fixed, the
generator formulas, the inverse of those of §2.2, do not depend on the normalization of the
leftward adjunction. Take them from the projected crossing formulas displayed before BSW-up
Theorems 4.2 and 8.2, on every ordered colour block, including the forward edge of a two-cycle
and the additional quantum relation after BSW-HKM (3.34); BSW-HKM Theorem 5.22 gives them in its
own crossing normalization. The leftward Kac–Moody data are those of the BSW-up §2 normalization
on both sides. The bubble product formulas are BSW-up (7.10) and, in its raw normalization,
(8.28); convert the latter to the monic `O` of the Conventions when computing `c`. Applying
Theorem A returns the original Kac–Moody action on its active colours, with the weight of `R_λ`
restricted to them. Starting from a Heisenberg action with parameter `t_R`, Theorem A followed by
the converse with the same `t_R` (a square root of `c` by §1.2) recovers it.

*Needs:* Layer 0; §§2.1–2.2, §§4.1–4.2; AbelianKacMoodyCategorifications §§0.1–0.2, §1.2, §3.2;
TwoKacMoodyAlgebras §4.1.

**Check.** In characteristic two let `q²` have order three. Base change the ordinary level-one
cyclotomic KLR action at vertex `1` to `Z=k[ε]/(ε²)` and translate every dot by `ε`. The KLR
polynomials depend only on dot differences, and the dot powers in the inversion maps undergo a
unitriangular change of basis. The translated dots are still nilpotent. For the vacuum projective
`P`, `End(P)=Z`, `FP=0` and the translated dot on `E₁P` is `ε`. The prescribed quantum dot is
`1+ε`, so §1.2 with `m(u)=u−(1+ε)` forces `t_P²=1+ε`, which has no solution in `Z`.

## Layer 6: examples (HKC6)

Each example satisfies the splitting hypotheses of the Conventions over the fields stated. Its
simple objects have endomorphism algebra `k`, by the reference given in each section. Its
spectrum is computed there and lies in `k`.

### 6.1 Symmetric groups

On `⊕_(d≥0) kS_d-mod^fd`, induction `E` and restriction `F` give a degenerate Heisenberg action
of charge `−1`. The dot on induction is right multiplication by `x_(d+1) = Σ_(a≤d) (a,d+1)` on
the induction bimodule. The crossing is right multiplication by `(d+1,d+2)`. Verify the Mackey
inversion `FE ≅ EF ⊕ Id` using the explicit coset bases of BSW-up §5. The rank-zero simple is
a generator of weight `−Λ_0`, and §2.3 computes the spectrum as the image of `ℤ` in `k`. Every
field splits the symmetric groups (SymmetricGroupBlocks §1.3).

With the tower rank retained, prove `ℂ ⊗ G₀ ≅ V(−Λ_0)`. In characteristic zero count the simples by
split semisimplicity and the conjugacy classes of each cycle type. In characteristic `p>0` use
the count by `p`-regular partitions. Compare these counts with the rank dimensions of the level-one
model (BSW-up §5). On partitions the residue of a box in row `r` and column `c` is `c−r`.

Compute the crystal on James's labels from §6.2. This is Kleshchev's modular branching rule.
- **The Schur functor.** Take `N>d` and the exact Schur functor `M ↦ eM` from polynomial
  `GL_N`-modules of degree `d` to `kS_d`-modules (ModularSchurWeyl Layers 1–2). It sends `L(λ)` to
  James's simple module `D_λ` (SymmetricGroupBlocks §1.5) when `λ` is `p`-restricted, and to zero
  otherwise. In characteristic zero every `λ` counts as restricted.
- **Induction.** Prove `e(V⊗M) ≅ Ind_(S_d)^(S_(d+1)) eM`. The weight spaces of `V⊗M` that make up
  `e(V⊗M)` are permuted transitively by the permutation matrices, and the stabilizer of
  `v_(d+1)⊗eM` is `S_d`. On this summand `Ω` acts as `Σ_(a≤d) (a,d+1) = x_(d+1)`. Both sides are
  elements of the Schur algebra, and they agree on its faithful module `V^(⊗d)`. So the functor
  intertwines `E_i` of §6.2 with `i`-induction.
- **Heads.** Let a module have simple head `L` with `eL ≠ 0`. It is a quotient of the projective
  cover of `L`, which is a summand of `S(N,d+1)e`, so its image has simple head `eL`.
- **Restricted shapes.** In the crystal of §6.2, `ẽ_i` keeps polynomial `p`-restricted shapes
  `p`-restricted. Suppose the addition in row `j` made row `j` exceed row `j+1` by `p`. Then
  `λ_(j+1) ≡ λ_j ≡ i` in the shifted coordinates, and the `+` in position `j+1` would survive to
  the right of position `j`.
- **Conclusion.** The head of the `i`-induction of `D_λ` is `D_(ẽ_iλ)`, computed by the rule of
  §6.2 on the shifted coordinates of `λ`. Transport this to `p`-regular labels by
  `D^μ ≅ D_(μ′) ⊗ sgn` (SymmetricGroupBlocks §1.5). The sign twist negates residues. Check that
  transposition and the sign twist carry the rule of §6.2 to the good-node rule of
  FockSpacesAndUglovCanonicalBases §1.2. In characteristic zero the result is Young's lattice with
  content-labelled edges, as in §1.3 there.

So the crystal is the level-one Fock crystal on James's labels, and its vacuum identification
in FockSpacesAndUglovCanonicalBases §§1.2–1.3 gives the lowest-weight crystal `B(−Λ_0)`, with no
comparison of perfect bases. Induction adds a box and raises the categorical weight, so it is
`ẽ_i` on simples and `f̃_i` in Fock space. Restriction exchanges the other two operators.

At fixed `d`, identify the nonzero weight categories with the blocks using residue contents and
Nakayama's theorem. Across all ranks, keep `d` with the derived affine weight, or equivalently
use BSW-up §5's lift by the null root. In characteristic `p`, adding a rim `p`-hook changes the
rank by `p` while leaving the derived weight unchanged.

*Needs:* §§2.2–2.3, §6.2; AbelianKacMoodyCategorifications §§2.1–2.2, §3.1; SymmetricGroupBlocks
§§1.2–1.3, §1.5, §§2.1–2.2, §2.4; ModularSchurWeyl Layers 1–2; FockSpacesAndUglovCanonicalBases
§§1.2–1.3.

**Check.** In characteristic two the only `2`-regular partition of `2` is `(2)`. It gives the
unique simple `kS_2`-module. Its rank distinguishes its block from the rank-zero block although
both have derived weight `−Λ_0`.

### 6.2 Rational representations of `GL_n`

Let `n≥1` and `p=char(k)≥0`, reading `ℤ/0` as `ℤ`, and take the diagonal torus `T` and upper triangular Borel `B` in
`G=GL_n`. Write `ρ=−Σ_j(j−1)δ_j` and `λ_j=(λ+ρ,δ_j)`, so `λ_1>⋯>λ_n` for a dominant weight.
On finite-dimensional rational modules take `E=V⊗−` and `F=V*⊗−` for the natural representation.
The upward dot acts by `Ω=Σ_(a,b) e_ab⊗e_ba`, and the upward crossing flips the two copies of `V`.
Verify the Heisenberg relations at central charge zero. Taking the adjoint mate gives the downward
dot `−Ω−n Id` on `V*⊗−`, with `Ω` evaluated in the dual representation on its first factor.
Each simple `L(λ)` has endomorphism algebra `k`. An endomorphism acts on the one-dimensional
`λ`-weight space by a scalar, and that space generates `L(λ)`.

Compute the Weyl filtration of each residue functor (BSW-up Lemma 6.1, using the mate for `F`).
The sections of `E_i Δ(λ)` are `Δ(λ+δ_j)` for the dominant additions with `λ_j ≡ i (mod p)`.
The sections of `F_i Δ(λ)` are `Δ(λ−δ_j)` for the dominant removals with `λ_j−1 ≡ i (mod p)`.
Each occurs once. For the filtration of `V⊗Δ(λ)`, let `M_j` be generated by `M_(j−1)` and
`v_j⊗v_+`, for a highest-weight vector `v_+`. Its section is a quotient of `Δ(λ+δ_j)`, or zero
when `λ+δ_j` is not dominant. `M_n=V⊗Δ(λ)`, by generating with the divided powers of the negative
root vectors, and the Weyl dimension formula makes the dimensions add up, so each section equals
`Δ(λ+δ_j)`. For `V*` use the weight basis in reverse order.
The existence of good filtrations does not give the eigenvalues. Compute them with the
Harish-Chandra central elements `z_r` of `Dist(G)`, which act on `Δ(ν)` by the elementary
symmetric polynomial `e_r(ν_1,…,ν_n)` in shifted coordinates. Brundan, *Centers of
degenerate cyclotomic Hecke algebras and parabolic category O*, Lemma 5.1, is over `ℂ`; redo it
integrally in the Kostant form. With `H=Σ_a e_aa`, `ρ=(0,−1,…,1−n)` and `z₂` the degree-two
coefficient `Σ_(a<b)[(e_aa+ρ_a)(e_bb+ρ_b)−e_ba e_ab]` of the column determinant,
`Δz₂=z₂⊗1+1⊗z₂−e₂(ρ)+H⊗H−Ω` and `z₁=H+e₁(ρ)`. On `V`, `H=1`; on `V*`, `H=−1`. So `z₂` acts on
`V⊗M` as `1⊗z₂+1⊗z₁−Ω`, and on `V*⊗M` as `1⊗z₂+1⊗(1−n−z₁)−Ω` with the raw `Ω`, which therefore
preserves the filtrations. Comparing `e₂` on a section gives `Ω=λ_j` on `Δ(λ+δ_j)`, and raw
`Ω=1−n−λ_j`, hence downward dot `λ_j−1`, on `Δ(λ−δ_j)`. Projection to generalized eigenspaces
is exact on the filtrations, and twisting by determinant powers shows every residue occurs, so
the spectrum is `ℤ/p`. BSW-up Lemmas 6.1 and 6.4 write `F_i` but state the removal condition
`λ_j−1 ≡ −n−i` of the raw `Ω`; for `F_i` cut out by the downward dot, reindex. For `GL_1` in
characteristic three at weight `0`, raw `Ω=0` and the downward dot is `−1`, so the removal lies
in `F_(−1)`, while the printed condition gives `0`.

Prove that the crystal of AbelianKacMoodyCategorifications §§2.1–2.2 on the simples `L(λ)` is
given by the tensor product rule (BSW-up Theorem 6.3, Remark 6.2). On `ℤ` one has
`ẽ_i(j)=j+1` when `j≡i` and `f̃_i(j)=j−1` when `j−1≡i`. Use Kashiwara's tensor rule in the order
`λ_1 ⊗ ⋯ ⊗ λ_n`. Reading left to right, enter `+` for `λ_j≡i` and `−` for `λ_j−1≡i`,
omit the other entries and cancel consecutive `−+` pairs. The rightmost surviving `+` raises its
coordinate and the leftmost surviving `−` lowers its coordinate. The dominant tuples form a union
of connected components.

BSW-up deduces Theorem 6.3 from Kleshchev's branching rules. Prove it instead by Losev's theorem
(AbelianKacMoodyCategorifications §2.4), as BSW-up Remark 6.6 suggests:
- **Highest weight structure.** `Rep(G)` is a lower finite highest weight category for the
  dominance order, with standard objects `Δ(λ)`. The value of `Σ_j λ_j` separates blocks. After
  twisting by a power of `det`, a finite lower set of dominant weights with one such value
  consists of polynomial weights of one degree `r`, and these form a lower set. The polynomial
  modules of degree `r` are the modules over the Schur algebra `S(n,r)` (ModularSchurWeyl Layer
  0). It is split quasi-hereditary with the Weyl modules as standard objects (StratifiedAlgebras
  §S8.2), and a lower-set truncation of a finite highest weight category is again one.
- **Losev's data** (Losev §4.2), for one residue `i`: `c(λ) = Σ_j jλ_j`. Two dominant weights lie
  in one class when, in each coordinate, they agree or one has `λ_j ≡ i` and the other `λ_j+1`.
  Mark the coordinates that vary within the class `j_1 < ⋯ < j_m`, with `+` when `λ_j ≡ i` and
  `−` when `λ_j−1 ≡ i`, and put `d(l) = j_l`. The Weyl filtrations above give (HWC0) and (HWC2).
  (HWC1), (HWC3) and (HWC4) are immediate.
- **The rule.** The coordinates that carry a sign in the rule above but do not vary in their class
  come in adjacent pairs `−+`, with `λ_(j−1) = λ_j+1` and `λ_j ≡ i`: moving either coordinate
  would break dominance. Such pairs cancel, so on each class Losev's rule is the rule above.

*Needs:* §2.2; AbelianKacMoodyCategorifications §§2.1–2.2, §2.4; KacMoodyPartII §0.3;
ReductiveGroups §9C, §10A, §10B, §10D; ModularSchurWeyl Layer 0; StratifiedAlgebras §S8.2.

**Check.** For `GL_1` in characteristic five, `E_0 k_0=k_1` and adjunction gives `F_0 k_1=k_0`.
The raw Casimir on `V*⊗k_1` is `−1` while the downward dot is `−(−1)−1=0`.

### 6.3 Frobenius kernels

For `r≥1` let `G_r=ker(Frob^r)`, `B_r=B∩G_r` and `T_r=T∩G_r`. For
`λ̄∈X(T_r)=X(T)/p^r X(T)`, inflate its character to `B_r` and form the baby Verma module
`Z_r(λ̄)=Dist(G_r) ⊗_(Dist(B_r)) k_λ̄`. Use the triangular PBW basis to prove
`dim Z_r(λ̄)=p^(r n(n−1)/2)`. Prove that its head `L_r(λ̄)` is simple, that these heads exhaust the
simples without repetition, and that `End(L_r(λ̄)) = k`. The weight-space argument of §6.2 does not
apply, since a `T_r`-weight space can have dimension greater than one. For example, for `GL₃` in
characteristic two with `r=1`, the weights `(2,1,0)` and `(0,1,2)` of the restricted simple module
agree modulo `2X(T)`. Instead, take a restricted lift `λ`, so that `L_r(λ̄) ≅ L(λ)|_(G_r)`.
Extending scalars to `k̄` gives `L(λ)` again, whose restriction stays simple. So
`End(L_r(λ̄)) ⊗_k k̄ = k̄`. For every dominant `λ` the restriction of `L(λ)` to `G_r` is
completely reducible, and it is irreducible exactly when `λ` is `p^r`-restricted, and then
isomorphic to `L_r(λ̄)` (ReductiveGroups §10E: Jantzen II.3.15 and Steinberg's tensor product
theorem, II.3.17).
In the shifted coordinates of §6.2 restricted means `1 ≤ λ_j−λ_(j+1) ≤ p^r`.

Use `V,V*`, the tensor flip and the same upward dot and its mate on finite-dimensional
`Dist(G_r)`-modules. Prove the charge-zero relations and compatibility with restriction from `G`.
The spectrum is `ℤ/p`. For the analogue of the two filtrations of §6.2, use three facts:
- the tensor identity `V ⊗ Z_r(λ̄) ≅ Dist(G_r) ⊗_(Dist(B_r)) (V ⊗ k_λ̄)`;
- exactness of induction from `Dist(B_r)`, as `Dist(G_r)` is free over it by the triangular PBW
  basis;
- the `B_r`-stable flag of `V` by weight vectors, taken in reverse order for `V*`.

So `V ⊗ Z_r(λ̄)` has sections `Z_r(λ̄+δ_j)` and `V* ⊗ Z_r(λ̄)` has sections `Z_r(λ̄−δ_j)`, for
every `j`, with no dominance condition. The elements `z₁, z₂` of §6.2 are built from the
degree-one matrix units, so they lie in `Dist(G_r)`. They are central, and act on each
`Z_r(ν̄)` by the shifted elementary symmetric scalars of its highest vector. The coproduct
identity of §6.2 then gives the residue on each section: `λ_j` for an addition and `λ_j−1` for a
removal, in shifted coordinates modulo `p^r`. This is BSW-up Lemma 6.4, with the removal condition
reindexed as in §6.2. Deduce BSW-up Theorem 6.5, labelling simples by `X(T_r)`, not by a lift to
`X(T)`: the crystal is the `n`-fold tensor product of the crystal on `ℤ/p^r` with the step rules
of §6.2 interpreted cyclically. Take a restricted lift `λ` of `λ̄`. Then
`E_iL_r(λ̄) ≅ res(E_iL(λ))`, which is nonzero exactly when `ε_i(λ)>0`, and it surjects onto
`res L(ẽ_iλ)`. That restriction is completely reducible, while `E_iL_r(λ̄)` has a simple head
by §2.1 for `Rep(G_r)`. So `res L(ẽ_iλ)` is irreducible, `ẽ_iλ` is restricted, and the head is
`L_r` of its reduction. A nonzero semisimple quotient of a module with simple head is that
head, which gives this step. Argue dually with socles and `F_i`. After each nonzero move the
new weight is again a restricted lift, so the argument iterates. The string lengths
`ε_i, φ_i` are read off the reduced signatures, which agree before and after reduction modulo
`p^r`, and the weights agree factor by factor. So reduction modulo `p^r` is a morphism of
crystals from the `X(T)` crystal of §6.2. A restricted lift exists: choose the successive
shifted differences in `{1,…,p^r}` working back from a lift of the last coordinate. For a
dominant `λ=λ⁰+p^rμ` with `λ⁰` restricted and `μ` of last coordinate zero, Steinberg gives
`res L(λ)` as `dim L(μ)` copies of `L_r(λ̄)`, irreducible exactly when `μ=0`.

*Needs:* §6.2; AbelianKacMoodyCategorifications §2.1; ReductiveGroups §9C, §10B, §10E.

### 6.4 Cyclotomic Hecke algebras

Let `m(u)∈k[u]` be monic of degree `ℓ` and split over `k`, so the spectrum lies in `k`. In the
quantum case require `m(0)≠0`, take the Hecke parameter `ξ=q²`, and choose `t ∈ kˣ` with `t²=m(0)`.
This needs `m(0)` to be a square in `k`. Neither square root is needed for the residue functors
or for the branching statements below. For any Hecke parameter `ξ ∈ kˣ ∖ {1}` and split `m` with
`m(0) ≠ 0`, these follow from CyclotomicHeckeAlgebras §§1.8–1.10 and
AbelianKacMoodyCategorifications Layer 2 directly. The square roots matter only for the
Heisenberg action itself. The simple modules have endomorphism algebra `k`, since `H_d^m` is
cellular (CyclotomicHeckeAlgebras §0.4). Equip `⊕_(d≥0) H_d^m-mod^fd` with the Heisenberg action
of charge `−ℓ` by induction and restriction. For `n(u)=1` the **additive Karoubi envelope** of the
Heisenberg quotient is equivalent to the tower of projectives. Transport the action to finite
modules using its induction and restriction bimodules (Brundan Theorem 1.7 in positive level in the
degenerate case, BSW-qH Theorem 9.5 and Remark 9.6 with second polynomial `1` in the quantum
case, BSW-HKM Remark 5.16). Identify right- and left-module
conventions by the anti-involution fixing the Hecke generators. For `ℓ=0` only rank zero survives.

The spectrum is the union of the full shift-orbits of the roots. For `a∈I` let `m_a` be the root
multiplicity and put `μ=Σ_a m_a Λ_a`. By §§4.2–4.3 the vacuum has weight `−μ` and the residue
functors agree with cyclotomic KLR induction and restriction. Prove that the simples carry
`B(−μ)`. Keep the strand-content grading, so that the degree-zero category is `k-mod^fd`. Use
cyclotomic categorification on projectives, identifying shifts at grading parameter one via
the graded lifts of indecomposable projectives. Use the degreewise pairing
`([P],[L]) ↦ dim Hom(P,L)` to identify `ℂ ⊗ G₀` with the contravariant restricted dual of
`V(−μ)`, hence with `V(−μ)`. For an infinite chain, take the union of the finite intervals of
colours containing the charge and the words being compared. Identify the simple and crystal bases
by the perfect-basis theorem at the common vacuum.

CyclotomicHeckeAlgebras §1.9 and Layer 3 use the highest-weight convention: induction is `F_j`,
restriction is `E_j`, and `K₀ ≅ V(Λ)`. Here induction is `E`, and the vacuum has lowest weight `−μ`.
Translate by exchanging `E_j` with `F_j`, and `V(Λ)` for `Λ = μ` with `V(−μ)`, by the Chevalley
involution. Matching the crystal labels here with the Specht-head labels `D(λ)` of
CyclotomicHeckeAlgebras §3.6 is the cyclotomic branching rule. Unlike the level-one rule of §6.1,
which follows from §6.2 through the Schur functor, it is not proved here.

For each orbit choose an origin `a` and an ordered list of integral charges `s_j` for its roots,
with repetitions. Thus the roots are `a+s_j` or `a q^(2s_j)`. For a finite orbit use the
empty-multipartition component for these charges modulo the orbit length, retaining the chosen
integer lifts for the good-node order. For an infinite orbit use the integer-content crystal.
For several orbits take the Cartesian product of the components, with each colour acting in its
own factor. The vacuum-preserving label sends categorical induction to adding the Fock good node
and restriction to removing it, as in §6.1. This identifies the heads and socles for residue
branching. The labelling depends on the chosen charges through its multipartition realization.

*Needs:* §§4.2–4.3; HeisenbergCategories §3.2, §4.2; AbelianKacMoodyCategorifications §§2.1–2.2, §3.1;
TwoKacMoodyAlgebras §4.1; CyclotomicHeckeAlgebras §§0.4–0.6, 1.7, 1.9–1.10;
FockSpacesAndUglovCanonicalBases §§1.2–1.3.

**Checks.** For `m=u(u−1)` in the degenerate case in characteristic zero, the one-strand algebra
is `k×k`. Its two simples have colours `0,1`, matching the two distinct first moves at charge
`(0,1)`. For `m=u²` the one-strand algebra instead has one simple, of colour zero, and the empty
bipartition has only one good `0`-arrow at charge `(0,0)`.

## Downstream consumers

- **A planned roadmap on branching and block equivalences**, described in SymmetricGroupBlocks,
  would compare the action of §6.1 with the cyclotomic KLR action on the symmetric-group tower
  and apply Scopes and RoCK criteria there. The categorifications of §§6.2–6.4 are possible inputs for similar applications.

## Scope and ownership

This roadmap owns the eigenfunctor decomposition of a Heisenberg module category, Theorem A in
both forms, the explicit second adjunction and bubble formulas, Theorem B and its comparison with
the Brundan–Kleshchev isomorphism, the converse theorem, and the four families of examples, including
baby Verma modules for `G_r`.

HeisenbergCategories owns the Heisenberg and Frobenius Heisenberg categories and their quotients.
AbelianKacMoodyCategorifications owns the abelian theory of Kac–Moody categorifications, their
crystals and their generalized cyclotomic quotients. CyclotomicHeckeAlgebras owns the
cyclotomic isomorphism and its completed affine form. SymmetricGroupBlocks owns the classical
modular theory of symmetric groups. This roadmap proves the modular branching rule in its crystal
form (§6.1); block equivalences are left to the planned roadmap SymmetricGroupBlocks describes. Category `O` for
`gl_n` and `gl_(m|n)`, `U_q(gl_n)` at roots of unity, reduced enveloping algebras `u_χ(gl_n)` with
nonzero `p`-character, rational
Cherednik algebras, and the Deligne categories `Rep GL_d` as generalized cyclotomic quotients are
further examples of BSW-HKM §1. They are outside this roadmap. The restricted enveloping algebra
`u(gl_n) = Dist(G₁)` is the case `r=1` of §6.3. So are the Brauer and iquantum
analogues.

## Exact supplier contracts

### From HeisenbergCategories

The two presentations, symmetries and oriented bubble series come from §§1.1–1.2 and Layer 2.
Section 3.2 supplies the induction and restriction actions on cyclotomic Hecke towers.
Sections 4.1–4.2 give the quotients `H_Z(m|n)`, their vacuum and upward-word endomorphism
algebras, and the comparison of the ordinary cyclotomic projective tower with the Karoubi envelope.

### From AbelianKacMoodyCategorifications

Sections 0.1–0.2 supply the two finiteness regimes, blocks and the criterion for a transformation
of sweet functors to be invertible. Sections 1.1–1.2 give the action, its type `A` normalization
and its bubble series. Sections 2.1–2.2 give the simple strings, their normal crystal and the
perfect basis. Section 2.4 computes the crystal of a highest weight categorification by the
tensor product rule (Losev). Section 3.1 transports the action between weight lattices. Section 3.2 constructs
`H_Z(μ|ν)` with its universal property and the upper bound on upward-word corners.

### From TwoKacMoodyAlgebras

Sections 1.2–1.4 and 3.1 supply the Kac–Moody 2-category, Brundan's presentation theorem and
2-representations. Section 4.1 identifies the split Grothendieck group of cyclotomic KLR
projectives with the lowest-weight module. Use the weight cover and the finite colour intervals
described in §6.4 above for the derived affine and infinite-chain cases.

### From CyclotomicHeckeAlgebras

Section 1.1 gives the quiver parameters and §1.8 the completed affine isomorphism with its dot and
crossing formulas. Sections 1.3–1.4 give the field-valued cyclotomic isomorphism. Sections 0.5 and
1.9 give the tower embeddings and the residue induction and restriction functors, and §1.7 the
componentwise Morita equivalence. Section 0.6 bounds the dot spectrum, and §1.10 gives
`1_J H^f_n ≅ R^Λ_n(Γ_J)` and the tower for every finite `J`.

### From KLRAlgebras

Section 1.3 gives the crossing rescaling used to reverse the sign of a single-edge polynomial.

### From SymmetricGroupBlocks

Sections 1.2–1.3 give the James labels and count of simples, and §1.5 the restricted labels
`D_λ` with `D^μ ≅ D_(μ′) ⊗ sgn`. Sections 2.1–2.2 and 2.4 give the
additive Jucys–Murphy elements, the core block idempotents and residue weights at fixed rank.

### From FockSpacesAndUglovCanonicalBases

Sections 1.2–1.3 supply the vacuum component and good-node operators for a finite cycle and for
an integer-content chain, including the level-one partition conventions.

### From KacMoodyPartII

Section 0.3 gives the abstract crystal tensor product with Kashiwara's tie convention.

### From ReductiveGroups

Section 9C gives `Dist(GL_n)` and the triangular bases for the Frobenius kernel distributions.
Sections 10A–10B give rational representations, integral torus weights and Weyl modules with
their simple heads, and §10D the polynomial criterion. Section 10E gives Frobenius twists, the
restriction of restricted simple modules to `G_r` and Steinberg's tensor product theorem.

### From ModularSchurWeyl

Layer 0 identifies polynomial `GL_n`-modules of degree `r` with `S(n,r)`-modules. Layers 1–2 give
the exact Schur functor and its values `D_λ` or `0` on the simple modules.

### From StratifiedAlgebras

Section S8.2 makes `S(n,r)` split quasi-hereditary with the Weyl modules as standard objects.

## References

- J. Brundan, *On the definition of Heisenberg category*, Algebr. Comb. 1 (2018), 523–544.
  [DOI](https://doi.org/10.5802/alco.26)
- J. Brundan, A. Savage and B. Webster, *On the definition of quantum Heisenberg category*
  (BSW-qH), Algebra Number Theory 14 (2020), 275–321. [Corrected text, arXiv:1812.04779v3](https://arxiv.org/abs/1812.04779v3)
- J. Brundan, A. Savage and B. Webster, *Heisenberg and Kac–Moody categorification*, Selecta
  Math. 26 (2020), Paper 74, [arXiv:1907.11988](https://arxiv.org/abs/1907.11988).
- J. Brundan, A. Savage and B. Webster, *An update on Heisenberg and Kac–Moody categorification*,
  J. Pure Appl. Algebra 230 (2026), 108315. [Journal article](https://doi.org/10.1016/j.jpaa.2026.108315) · [arXiv:2508.14378v1](https://arxiv.org/abs/2508.14378v1)
- J. Brundan and A. Kleshchev, *Blocks of cyclotomic Hecke algebras and Khovanov–Lauda algebras*,
  Invent. Math. 178 (2009), 451–484.
- J. Brundan and N. Davidson, *Categorical actions and crystals*, Contemp. Math. 683 (2017), 105–147.
  [DOI](https://doi.org/10.1090/conm/683/13724)
- J. Chuang and R. Rouquier, *Derived equivalences for symmetric groups and
  `sl₂`-categorification*, Ann. of Math. 167 (2008), 245–298.
- K. Misra and T. Miwa, *Crystal base for the basic representation of `U_q(sl̂(n))`*, Comm. Math.
  Phys. 134 (1990), 79–88.
- A. Kleshchev, *Branching rules for modular representations of symmetric groups II*, J. Reine
  Angew. Math. 459 (1995), 163–212.
- A. Berenstein and D. Kazhdan, *Geometric and unipotent crystals II. From unipotent bicrystals
  to crystal bases*, Contemp. Math. 433 (2007), 13–88.
- A. Kleshchev, *Branching rules for modular representations of symmetric groups III*, J. London
  Math. Soc. 54 (1996), 25–38.
- I. Losev, *Highest weight `sl₂`-categorifications I: crystals*, Math. Z. 274 (2013), 1231–1247,
  [arXiv:1201.4493v2](https://arxiv.org/abs/1201.4493v2), §4.2 and Theorem 5.1.
- J. C. Jantzen, *Representations of algebraic groups*, 2nd ed., Part II, Chapters 3 and 9.
- J. Brundan, *Centers of degenerate cyclotomic Hecke algebras and parabolic category O*,
  Represent. Theory 12 (2008), 236–259, Lemma 5.1.
