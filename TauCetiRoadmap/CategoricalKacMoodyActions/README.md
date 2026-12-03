# Roadmap: Kac–Moody 2-categories and categorical actions

**Summary.** A categorical action of a Kac–Moody algebra replaces the operators
`E_i` and `F_i` on a representation by exact functors between weight categories.
Dots, crossings and adjunction maps are natural transformations, and their
relations recover the KLR algebras on strings of like-oriented functors.
This roadmap constructs the graded Kac–Moody 2-category for a symmetrizable
Cartan datum, its integrable actions, and the action on cyclotomic KLR module
categories. Starting from Brundan's Rouquier presentation, its first main
theorem constructs the opposite adjunction and proves the full diagrammatic
relations. Its second identifies the universal highest-weight action with
projectives over deformed cyclotomic KLR algebras, whose cyclotomic coefficients
are bubble parameters. Specializing these parameters to zero gives the usual
cyclotomic action and its compatibility with the highest-weight module and
crystal. Its third constructs Rickard complexes giving reflection equivalences
on bounded homotopy categories, and on bounded derived categories for exact
abelian actions with the boundedness specified in Layer 5. KLRAlgebras provides the one-directional
diagram algebra, induction and cyclotomic quotients. KacMoodyPartII provides
the abstract crystals and the quantum highest-weight crystal. GrothendieckEulerForms
provides graded Grothendieck groups. AffineCategoricalBlocks will use the
derived equivalences to study Scopes chambers and RoCK blocks;
HeisenbergCategorification and BrauerAndIQuantum will compare their actions
with this one.

Layer 0 builds the additive graded 2-categorical carrier. Layer 1 presents
the Kac–Moody 2-category and proves its local relations are coherent. Layer 2
develops 2-representations and integrability. Layer 3 constructs the
cyclotomic action. Layer 4 identifies crystals and Grothendieck groups.
Layer 5 constructs the reflection complexes.

## Conventions

- Use the finite symmetrizable Cartan datum `(I,A,d)` and weight lattice `P`
  of KacMoody and QuantumEnvelopingAlgebras, with
  `a_ij = ⟨α_j,h_i⟩`. The 2-category has objects `λ ∈ P`;
  `E_i 1_λ : λ → λ+α_i` and `F_i 1_λ : λ → λ−α_i`.
- The coefficient ring is a commutative ring `k` in degree zero. Use the homogeneous KLR polynomials
  `Q_ij(u,v)` and parameters of KLRAlgebras. Grading shift `⟨1⟩`
  multiplies a Grothendieck class by `q`; dots on an `i`-strand have degree
  `2d_i`, and a crossing of `i,j` strands has degree `−d_i a_ij`.
- Horizontal composition reads right to left as functor composition. A
  downward word `F_(i_n)⋯F_(i_1)1_λ` acts by successive induction in the
  listed order. Record the parameter and strand-index translation from
  Brundan's upward generators and normalized downward mates to KLRAlgebras;
  the latter fixes the algebra acting on induction strings.
- A graded 2-representation is a graded additive pseudofunctor into
  graded additive categories, graded functors and homogeneous natural
  transformations, with exact functors for exact or abelian targets.
  Its weight categories may be zero. Integrable means that for every object,
  sufficiently long iterates of every `E_i` and `F_i` vanish; finiteness
  hypotheses used for reflection complexes are stated at that target.
- Use Brundan, Definition 1.1: upward dots and crossings, the unit
  `η_λ : 1_λ → F_i E_i 1_λ` and counit `ε_λ : E_i F_i 1_λ → 1_λ`
  of `E_i ⊣ F_i`, the KLR and triangle relations, and the inversion
  relations (1.11)–(1.13). The unit and counit have degrees
  `d_i(1+⟨λ,h_i⟩)` and `d_i(1−⟨λ,h_i⟩)`, respectively.
  The maps of the opposite adjunction `F_i ⊣ E_i` are constructed
  inside this category, using Definition 1.2 and Sections 3–5 of Brundan.
  Their unit and counit have degrees `d_i(1−⟨λ,h_i⟩)` and
  `d_i(1+⟨λ,h_i⟩)`. Use his parameter-dependent mate relations and
  bubble normalization throughout.
- For `n = ⟨λ,h_i⟩ ≥ 0`, the graded inversion relation has the summands
  `E_i F_i 1_λ ≅ F_i E_i 1_λ ⊕ ⨁_(r=0)^(n−1) 1_λ⟨d_i(n−1−2r)⟩`.
  For `n ≤ 0` use the reverse decomposition with `−n` identity summands.
  Negative-degree bubble vanishing and degree-zero bubble evaluations
  are consequences of the presentation, proved in Layer 1.

## Layer 0: graded linear 2-categories and completion

Construct small `k`-linear graded hom categories with horizontal composition,
grading shifts, finite direct sums and zero 1-morphisms. Build the free strict
2-category on a weighted computad of generating 1- and 2-morphisms, its
quotient by homogeneous local relations, and the additive and idempotent
completions with their universal properties. Compare strict 2-functors from
the presentation with pseudofunctors from its bicategorical realization;
carry associators and unitors in that comparison. Use Mathlib's existing
`CategoryTheory.Bicategory` and pseudofunctor vocabulary for the realized
actions. *Needs:* Mathlib category, bicategory, graded module and quotient
APIs; GrothendieckEulerForms for the eventual exact-category targets.

**Checks.** With no generating 1-morphisms, the presentation has only the
identity at each object. Idempotent completion splits a nontrivial projector
but leaves every original hom as a fully faithful subcategory.

## Layer 1: the Kac–Moody 2-category

Present the upward dots and crossings and the single adjunction `E_i ⊣ F_i`
as in the Conventions. Form the mixed crossings from these generators and
adjoin two-sided inverses to the matrices in Brundan's inversion relations.
Construct downward dots and crossings by his normalized mate formulas.
Construct the opposite unit and counit from the inverse matrices and prove
the triangle identities for `F_i ⊣ E_i`. Derive the infinite Grassmannian
relation, fake bubbles, curl identities, bubble evaluations and the
parameter-dependent cyclicity relations. Prove Brundan's comparison with
the full Khovanov–Lauda presentation, including the inverse functor.

Give the explicit normalization identifying downward endomorphisms with
the KLRAlgebras presentation. Show that all local relations are homogeneous
and remain true after reindexing and restriction to a Levi subdatum.
Prove the universal property for the generators, relations and inverses
of the defining presentation. *Needs:* Layer 0; KLRAlgebras Layers
0–3; QuantumEnvelopingAlgebras root and weight conventions.

**Checks.** At `sl₂` weight zero, `EF 1_0 ≅ FE 1_0` has no identity
summand. At weight one it has one unshifted identity summand. The closed
degree-zero clockwise bubble has Brundan's prescribed value; a negative-degree
bubble vanishes. These detect the adjunction and curl normalization.

## Layer 2: integrable categorical actions

Define an action as a graded pseudofunctor from Layer 1 into the 2-category
of graded `k`-linear additive categories and functors, with exactness when
the categories are exact or abelian. Give a recognition theorem in terms of
functors `E_i,F_i`, the adjunction `E_i ⊣ F_i`, upward dots and crossings,
and the inversion relations: restriction to the
generators is an equivalence between actions and coherent generator data
satisfying this defining presentation. Recover the opposite adjunction
and bubble identities from Layer 1. Develop restrictions to Levi data,
direct sums and changes of scalars. Prove that the weightwise split
Grothendieck groups carry the `U_𝒜` action with the quantum Serre and
commutator relations; for abelian categories also compare the ordinary
Grothendieck group and its dual pairing with projectives. *Needs:* Layer 1;
GrothendieckEulerForms; QuantumEnvelopingAlgebras Layers 1, 3.

## Layer 3: universal and specialized cyclotomic actions

For a dominant integral `Λ`, set `m_i = ⟨Λ,h_i⟩` and
`S_Λ = k[a_(i,r) | i ∈ I, 1 ≤ r ≤ m_i]`, with
`deg a_(i,r) = 2d_i r`. Construct the deformed cyclotomic algebra
`Ř^Λ(ν)` over `S_Λ` by imposing the monic relation
`p_i(y_1)e(i,…) = 0`, where
`p_i(u) = u^(m_i) + Σ_(r=1)^(m_i) a_(i,r) u^(m_i−r)`.
Identify these coefficients with the fake-bubble coefficients in the
highest-weight region, using the infinite Grassmannian relation and the
sign translation to Webster, Section 3.5, Definition 3.24.

Take the principal 2-representation `U(Λ,−)` and quotient by the ideal
of morphisms factoring through a 1-morphism `u E_i 1_Λ`. Prove that its
additive Karoubi completion is equivalent, weight by weight and compatibly
with the action, to graded finitely generated projective `Ř^Λ(ν)`-modules.
Its highest object has endomorphism ring `S_Λ`. Prove its universal
property: evaluation at this object identifies strongly equivariant
functors into an additive idempotent-complete action with the objects of
weight `Λ` killed by all `E_i`. Include equivariant natural transformations.
Prove freeness of each deformed algebra over `S_Λ` and compatibility with
graded base change, taking the additive Karoubi completion after base
change. These are the graded versions of Webster, Proposition 3.25 and
Corollaries 3.26–3.27.

Specialize all `a_(i,r)` to zero to recover `R^Λ(ν)` of KLRAlgebras.
For a field `k`, let the specialized weight category at
`Λ−ν` be graded finitely generated projective `R^Λ(ν)`-modules, and
separately its finite-dimensional graded module category. Use the
induction and restriction bimodules of KLRAlgebras Layer 6 for `F_i,E_i`.
Construct the upward dot and crossing maps, the defining adjunction and
the mixed-strand inverses on bimodules, including their grading shifts.
Transport the opposite adjunction and derived diagrammatic identities
from Layer 1. Prove that the highest-weight category is finite-dimensional
graded `k`-vector spaces, that higher weights vanish, and that the action
is integrable.
*Needs:* Layers 1–2; KLRAlgebras Layers 3, 6.

**Checks.** For `sl₂`, `Λ = ω`, only weights `ω` and `−ω` occur;
`F_i^2` kills the highest object. Before specialization its highest
endomorphism ring is `k[a_(i,1)]`, and the one-strand relation is
`y_1 + a_(i,1) = 0`; after specialization they become `k` and `y_1 = 0`.
For `Λ = 2ω`, the middle weight
category is nonzero and the `EF/FE` decomposition has two shifted
identity summands at the highest weight.

## Layer 4: decategorification and crystals

Compare the `U_𝒜` action of Layer 2 on the projective Grothendieck group
of Layer 3 with the isomorphism `K₀(R^Λ) ≅ V_𝒜(Λ)` in KLRAlgebras Layer 6;
prove that the highest projective maps to `v_Λ`, and that divided-power
functors correspond to divided powers. On simple modules, define the
partial `ẽ_i` from the socle of restriction and `f̃_i` from the head of
induction, with their unique self-dual grading shifts. Prove the normal
crystal axioms and identify this crystal with `B(Λ)` of KacMoodyPartII,
carrying the trivial `R^Λ(0)`-module to the highest element. Give the
uncyclotomic `B(∞)` comparison by the same head/socle operators, with
its highest-weight truncations giving the cyclotomic crystals. *Needs:* Layer 3;
KLRAlgebras Layers 4–6; KacMoodyPartII Layers 0–4.

**Check.** In rank one, the unique self-dual simple at each nonzero
weight of `R^(mω)` forms the string of length `m`; no extra simple
appears from a grading shift.

## Layer 5: Rickard complexes and reflection equivalences

For each `i` and each pair of weights related by `s_i`, construct the
finite Rickard complex from divided-power `E_i` and `F_i` functors,
with differentials built from the counit and nilHecke idempotents.
Prove `d² = 0`, independence of the chosen split idempotents, and construct
an inverse complex and homotopies exhibiting the two composites as identities.
First treat an integrable additive idempotent-complete action whose support
on the line `λ + ℤα_i` is finite; this makes the complexes bounded as
complexes of functors. Obtain equivalences of bounded homotopy categories.
For abelian actions by exact functors, prove that the complexes preserve
acyclic complexes and descend to equivalences of bounded derived categories.
Prove the required finite support on each such line for the specialized
cyclotomic action. State the effect on Grothendieck groups as the quantum
Weyl group operator, with the chosen grading shifts and homological signs.
*Needs:* Layers 1–3; KLRAlgebras divided powers; KacMoody Weyl group.

**Check.** In rank one with `Λ = ω`, the reflection exchanges the two
one-dimensional weight categories; compute the complexes and their
grading shifts directly on the unique simple objects.

## Scope and ownership

This roadmap owns the Kac–Moody 2-category, its action interface, the
universal deformed and specialized cyclotomic KLR actions, their base-change
comparison, the specialized crystal comparison and Rickard reflection
equivalences. Braid relations and coherence for composites of reflection
complexes are outside this roadmap's scope.
KLRAlgebras owns one-directional algebras and their `K₀` theorem;
KacMoodyPartII owns quantum crystals. AffineCategoricalBlocks owns
criteria for a reflection equivalence to be t-exact, Scopes chambers
and RoCK blocks. Heisenberg and Brauer comparisons, weighted KLRW and
geometric actions have their own roadmaps.

## Exact supplier contracts

### From KLRAlgebras

Layers 0–2 provide Demazure/nilHecke operators, the homogeneous KLR
presentation, polynomial representation and basis. Layer 3 supplies
induction, restriction and divided-power idempotents. Layers 4–6 supply
simple-module operators, projective Grothendieck groups, cyclotomic
quotients and their integrable highest-weight module.

### From KacMoody and QuantumEnvelopingAlgebras

KacMoody Layers 0 and 2 supply the Cartan realization, weight lattice
and Weyl group. QuantumEnvelopingAlgebras Layers 1 and 3 supply the
generic quantum algebra and integral divided-power form.

### From KacMoodyPartII

§0.3 supplies abstract crystals, Layers 2–3 the highest-weight crystal
`B(Λ)`, normal crystals and the tensor product theorem, and Layer 4 the
path comparison.

### From GrothendieckEulerForms and Mathlib

Use graded exact structures and `LaurentK0` from GrothendieckEulerForms.
Use Mathlib bicategories, pseudofunctors, adjunctions, functor categories,
graded modules and homotopy categories. The open Mathlib PRs on
[icons](https://github.com/leanprover-community/mathlib4/pull/28244) and
the [bicategory of triangulated categories](https://github.com/leanprover-community/mathlib4/pull/38752)
concern general categorical infrastructure rather than the Kac–Moody
presentation; use their resulting APIs when available and build the
needed graded 2-category here.

### Existing formalizations

[string-diagrams-lean](https://github.com/apellis/string-diagrams-lean)
develops linear diagram presentations, bicategorical interpretations,
completions and mate calculus. [categorification-lean](https://github.com/apellis/categorification-lean)
develops the Rouquier/Brundan relation chase in `TwoRep/RouqFullCL.lean`
and universal cyclotomic projectives in `KLR/CyclotomicAction/VacuumUniversal.lean`.
Compare these with Layers 0–3, including parameter normalization, grading,
base-ring and universe hypotheses. [dg-lean](https://github.com/apellis/dg-lean)
supplies prior work on derived categories and graded Grothendieck groups.
Coordinate integration under the repository's porting policy and compare
their interfaces with the existing Mathlib/Tau Ceti APIs.

## References

- R. Rouquier, *2-Kac–Moody algebras*, arXiv:0812.5023.
- M. Khovanov and A. Lauda, *A diagrammatic approach to categorification
  of quantum groups III*, Quantum Topol. 1 (2010), 1–92.
- J. Brundan, *On the definition of Kac–Moody 2-category*, Math. Ann.
  364 (2016), 353–372, [arXiv:1501.00350](https://arxiv.org/abs/1501.00350),
  Definitions 1.1–1.2 and Sections 3–5.
- B. Webster, *Knot invariants and higher representation theory*,
  [arXiv:1309.3796](https://arxiv.org/abs/1309.3796), Section 3.5.
- J. Brundan, A. Savage and B. Webster, *Heisenberg and Kac–Moody
  categorification*, [arXiv:1907.11988](https://arxiv.org/abs/1907.11988),
  Section 5.2.
- J. Chuang and R. Rouquier, *Derived equivalences for symmetric groups
  and sl₂-categorification*, Ann. of Math. 167 (2008), 245–298.
- A. Lauda and M. Vazirani, *Crystals from categorified quantum groups*,
  Adv. Math. 228 (2011), 803–861.
- B. Webster, *RoCK blocks for affine categorical representations*,
  J. Combin. Algebra (2024).
