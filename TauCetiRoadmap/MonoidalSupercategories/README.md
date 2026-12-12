# Roadmap: monoidal supercategories

**Summary.** A *supercategory* is a category enriched in super modules: every Hom space is
`ℤ/2`-graded and composition is even. In a *monoidal supercategory* the tensor product of morphisms
obeys the super interchange law, `(f ⊗ g) ∘ (h ⊗ k) = (−1)^(|g||h|) (f ∘ h) ⊗ (g ∘ k)`. So sliding an
odd morphism past another changes a sign, and string diagrams are invariant only up to those signs.
These categories carry every diagrammatic categorification with odd generators: Frobenius
superalgebras in Heisenberg categories, Clifford algebras in isomeric categorification, odd nilHecke
algebras and odd Khovanov homology, and Lie superalgebras.

The roadmap follows Brundan–Ellis, *Monoidal supercategories* (cited as BE), §§1–6. A
*`Π`-supercategory* has, for each object `λ`, an object `Πλ` with an odd isomorphism `Πλ ≅ λ`. BE's
main theorems compare the various super notions, and the roadmap proves them.

- *Envelopes* (BE Theorems 1.9 and 4.3). The `Π`-envelope `A_π` of a supercategory `A` is a
  `Π`-supercategory, and restriction along `A → A_π` is a superequivalence
  `ℋom(A_π, B) ≃ ℋom(A, B)` for every `Π`-supercategory `B`: `−_π` is left 2-adjoint to the
  forgetful 2-functor.
- *Supercategories versus `Π`-categories* (BE Lemma 5.1, Theorem 5.3, Corollary 5.6). Taking even
  morphisms makes a `Π`-supercategory into a `Π`-category: an ordinary category with an endofunctor
  `Π` and an isomorphism `ξ : Π² ≅ id`. The associated-supercategory construction inverts this, and
  the 2-categories of `Π`-supercategories and of `Π`-categories are 2-superequivalent.
- *Monoidal versions* (BE Theorem 1.15). The same comparison holds for monoidal `Π`-supercategories
  and monoidal `Π`-categories. The `Π`-envelope of a monoidal supercategory is monoidal, with BE's
  sign formula.
- *2-supercategories* (BE Theorems 4.9 and 5.5, Lemma 5.4). The same for 2-supercategories and
  `Π`-2-categories. This is the setting for super Kac–Moody 2-categories.
- *Graded versions and Grothendieck rings* (BE §6, §1.5). Graded supercategories, `(Q, Π)`-envelopes,
  and super Karoubi envelopes. The split Grothendieck ring of a graded monoidal supercategory is an
  algebra over `ℤ_π[q, q⁻¹]`, where `ℤ_π = ℤ[π]/(π² − 1)`.

Beyond BE, the roadmap builds strict monoidal supercategories and 2-supercategories presented by
generators and relations with parities, with their string-diagram calculus and pivotal structures. It
also builds module supercategories, symmetric products, localizations, and free symmetric monoidal
supercategories on an algebra, which Frobenius Heisenberg categories need.

The roadmap builds on Mathlib's `ℤ/2`-graded algebra (`GradedAlgebra`, `GradedTensorProduct` with its
Koszul sign) and bicategories. It supplies HeisenbergCategories. TwoKacMoodyAlgebras' presentations of
linear 2-categories are the purely even case of Layer 5. Alex Ellis's `string-diagrams-lean`
supplies Brundan–Ellis constructions and string-diagram presentations for Layers 0–5.

Layer 0 builds superspaces, superalgebras and superbimodules. Layer 1 builds supercategories,
`Π`-supercategories, envelopes and the comparison with `Π`-categories. Layer 2 builds monoidal
supercategories and their `Π`-versions. Layer 3 builds 2-supercategories. Layer 4 builds graded
versions, Karoubi envelopes and Grothendieck groups. Layer 5 builds presentations and string
diagrams. Layer 6 builds module supercategories, symmetric products and localizations.

## Conventions

- **Base.** `k` is a commutative ring. A *superspace* is a `ℤ/2`-graded `k`-module `V = V_0̄ ⊕ V_1̄`.
  The braiding `v ⊗ w ↦ (−1)^(|v||w|) w ⊗ v` makes superspaces a symmetric monoidal category `SVec`.
  Graded superspaces carry an extra `ℤ`-grading, which never contributes signs.
- **Superalgebras** are `k`-algebras with a `GradedAlgebra` grading by `ZMod 2`. Tensor products have
  the product `(a′ ⊗ b)(a ⊗ b′) = (−1)^(|a||b|) a′a ⊗ bb′` (Mathlib's `GradedTensorProduct`).
  BE's super-opposite (Remark 1.3) has `a • b = (−1)^(|a||b|) ba`.
- **Diagrams** are read bottom to top; `f ⊗ g` puts `f` to the left of `g`.
- **Signs.** Use BE's sign conventions with the corrections recorded in `string-diagrams-lean`:
  - the composition rule for odd morphisms of the associated supercategory in the proof of BE
    Lemma 5.1 carries a minus sign;
  - the odd–odd horizontal composition rule of the associated `Π`-2-supercategory (BE (5.5)) is
    corrected to match;
  - in BE Definition 2.2(iii) the 2-natural transformations of `2-𝔖ℭ𝔄𝔗` are taken in the form for
    which BE Theorem 5.5 holds.

  State each corrected formula as a definition, with a Check showing that the printed sign fails.

## Layer 0: superspaces and superalgebras (MSC0)

- **Superspaces** (BE Example 1.2): `SVec` and its symmetric braiding (BE §1.2); quotients by
  graded submodules; finite-dimensional superspaces over a field; graded superdimension
  `Σ q^n π^r dim V_(n,r)`.
- **Superalgebras** (BE Example 1.2(ii)) as one-object supercategories; super-opposites (BE Remark
  1.3); the unit supercategory `I`.
- **Superbimodules** (BE Example 1.2(iii), 1.5(i)): `(A, B)`-superbimodules with homomorphisms
  `f(avb) = (−1)^(|f||a|) a f(v) b`; the balanced tensor product over a superalgebra; `A-SMod-A` as
  a monoidal supercategory.
- **Symmetric Frobenius superalgebras** over `k`: a supersymmetric nondegenerate trace, with `A` free
  of finite rank with dual homogeneous bases. Construct the basis-independent Casimir tensor.
  Two even homogeneous traces of the same degree differ by a degree-zero even central unit.
- **Symmetric superalgebra.** Construct the symmetric algebra in supermodules using the Koszul
  braiding, with its universal property for parity-preserving maps to supercommutative algebras.
  Allow an independent integer grading. Give scalar extension and its universal property, also
  for supermodules over a supercommutative base.

*Needs:* Mathlib `GradedAlgebra`, `GradedTensorProduct`, `DirectSum`, `ZMod 2`.

**Check.** In `Λ(ξ) ⊗ Λ(ξ)`, `ξ` odd, `(ξ ⊗ 1)(1 ⊗ ξ) = ξ ⊗ ξ` and `(1 ⊗ ξ)(ξ ⊗ 1) = −ξ ⊗ ξ`.

## Layer 1: supercategories, `Π`-supercategories and envelopes (MSC1)

- **Supercategories** (BE Definition 1.1): superfunctors; supernatural transformations, even or odd,
  and their parity components; superequivalences; the underlying category of even morphisms; the
  product `A ⊠ B` (BE after Example 1.2) and the opposite supercategory with
  `g^op ∘ f^op = (−1)^(|f||g|)(f ∘ g)^op`.
- **`Π`-categories and `Π`-supercategories** (BE Definitions 1.6, 1.7): `ξ = ζζ`, `Πζ = −ζΠ`
  (BE Lemma 3.2), and the formulas of BE Corollary 3.3.
- **`Π`-envelope** (BE Definition 1.10). `A_π` has objects `Π^a λ` and
  `Hom(Π^a λ, Π^b μ) = Π^(a+b) Hom(λ, μ)`. **Lemma** (BE Lemma 4.1): `J : A → A_π` is a superequivalence
  if and only if `A` is `Π`-complete. **Theorem** (BE Theorem 4.3): extension along `J` is a
  superequivalence `ℋom(A, νB) ≃ ℋom(A_π, B)`, natural in `A` and `B`.
- **Associated supercategory** (BE (5.1)–(5.2), Lemma 5.1, Theorem 5.3). The functors `E₁`
  (underlying `Π`-category) and `D₁` (associated `Π`-supercategory) are mutually inverse up to
  isomorphism, and `𝔻₁ : Π-ℭ𝔞𝔱 → E₂(Π-𝔖ℭ𝔞𝔱)` is a strict `Π`-2-functor.

*Needs:* Layer 0; Mathlib bicategories and pseudofunctors.

**Check.** Over a field, `k` and `Πk` are isomorphic in the `Π`-envelope of `SVec` by an odd
isomorphism but not by an even one.

## Layer 2: monoidal supercategories (MSC2)

- **Monoidal supercategories** (BE §1): the super interchange law, strictness, and monoidal
  superfunctors. `End(A)` is a strict monoidal supercategory (BE Example 1.5(ii)).
- **Monoidal `Π`-supercategories and `Π`-categories** (BE Definitions 1.12–1.14).
- **Theorem** (BE Definition 1.16, Theorem 1.15). The `Π`-envelope of a monoidal supercategory is
  monoidal, with `f^b_a ⊗ g^d_c = (−1)^(a|g| + |f|d + ad + ac) (f ⊗ g)^(b+d)_(a+c)`. Monoidal
  superfunctors extend uniquely along `J`, and the 2-categories `Π-SMon` and `Π-Mon` are equivalent.

*Needs:* Layer 1.

**Check.** For odd endomorphisms `f, g` of the unit, `f ⊗ g = −g ⊗ f`.

## Layer 3: 2-supercategories (MSC3)

- **2-supercategories** (BE Definition 2.2, with the correction of Conventions): 2-superfunctors,
  2-natural transformations, supermodifications, and superequivalences in both formulations of
  Definition 2.2, with the super Whitehead theorem relating them. `𝔖𝔅𝔦𝔪`, the 2-supercategory of
  superalgebras and superbimodules (BE §2).
- **`Π`-2-supercategories** (BE Definition 3.1). The `Π`-envelope of a 2-supercategory (BE
  Definition 4.4, Lemma 4.5) and its universal property (BE Lemma 4.7, Theorem 4.9, Remark 4.10).
- **`Π`-2-categories** (BE Definition 5.2). **Theorem** (BE Lemma 5.4, Theorem 5.5, Corollary 5.6):
  `Π-2-Cat ≃ Π-2-SCat`, and `Π-𝔖ℭ𝔞𝔱` is 2-superequivalent to the associated `D₂(Π-ℭ𝔞𝔱)`.

*Needs:* Layers 1–2.

## Layer 4: gradings, Karoubi envelopes and Grothendieck groups (MSC4)

- **Graded supercategories** (BE §6), the graded product `⊠` and the monoidal category `GSCat`. The
  `(Q, Π)`-envelope with grading shifts `Q^m` (Brundan–Savage–Webster, *Foundations of Frobenius
  Heisenberg categories* (cited as BSW-F), Definitions 2.1–2.2), and the graded forms of Layers 1–3.
- **Super Karoubi envelopes** (BE §1.5, Example 1.17). `SKar(A)` is additive and idempotent complete
  and inherits `Π`- and monoidal structures. `SKar(I) ≃ SVec_fd` over a field, monoidally.
  `SKar(A)` for a superalgebra `A` is equivalent to finitely generated projective right
  `A`-supermodules. For a small supercategory `𝒞` form its locally unital superalgebra with
  corners `1_Y B 1_X = Hom(X,Y)`. Sending `X` to `1_X B` extends to equivalences from
  `Kar(𝒞_π)` to finite projective right supermodules and from `Kar(𝒞_(q,π))` to graded
  projectives in the graded case (BSW-F (2.11)–(2.12)).
- **Grothendieck groups.** Split `K₀` with `[ΠX] = π[X]` and `[QX] = q[X]`, as a `ℤ_π[q, q⁻¹]`-module,
  and a ring for monoidal supercategories. Krull–Schmidt for Hom-finite supercategories with parity.

*Needs:* Layers 1–3; GrothendieckEulerForms Layer 2.

**Check.** Over a field, `K₀(SKar(I)) = ℤ_π`, with `[k^(m|n)] = m + nπ`.

## Layer 5: presentations and string diagrams (MSC5)

- **Presentations.** Strict monoidal supercategories and strict 2-supercategories presented by
  objects (or regions and strand colours), homogeneous generating morphisms with parities and degrees,
  and relations; the quotient by the tensor ideal of the relations and of the Koszul-signed
  interchange law; and the universal property for (2-)superfunctors. A relation "this matrix of
  morphisms is invertible in the additive envelope" is imposed by adjoining an inverse matrix. The
  purely even case is TwoKacMoodyAlgebras §§0.2–0.3.
- **String diagrams.** Morphisms are linear combinations of diagrams, and the interchange law holds
  for arbitrary diagrams with the sign `(−1)^(|f||g|)`. Reflections, rotations and colour maps of
  signatures induce functors, with their Koszul signs. Odd endomorphisms of the unit supercommute.
- **Gradings** of presentations, and the homogeneous decomposition of Hom spaces.
- **Duals and pivotality.** Biadjunctions, mates and pivotal structures in any bicategory; pivotal
  extensions of presentations; cyclicity of generators.

*Needs:* Layers 2–4; TwoKacMoodyAlgebras §§0.2–0.3; DiagrammaticCoherence Layer 2.

## Layer 6: module supercategories, symmetric products and localization (MSC6)

- **Module supercategories.** Give the action specified by a strict monoidal superfunctor
  `𝒞 → End(𝒜)` and the induced left action on a quotient by a left tensor ideal.
- **Extension of scalars and linear products.** For a supercommutative `k`-superalgebra `R`,
  construct `R ⊗_k 𝒞` by extending Hom spaces. Composition satisfies
  `(r⊗f) ∘ (s⊗g)=(−1)^(|f||s|)rs⊗(f∘g)`. Prove compatibility with monoidal presentations
  and quotients by the extended relations. For `R`-linear module supercategories use the
  product `𝒱 ⊠_R 𝒲` with tensor products of Homs and signed composition, and extend the two
  actions to its additive, parity and Karoubi completion. For projectives over two
  `R`-superalgebras this completion is equivalent to projectives over their tensor product.
  Prove this on the two regular modules and pass to shifts, finite sums and summands
  (BSW-F §§2, 6).
- **Symmetric product** (BSW-F §3). For presented strict monoidal supercategories `𝒞, 𝒟`, the free
  product with adjoined even degree-zero isomorphisms `σ_(X,Y) : X ⊗ Y → Y ⊗ X`, natural in both
  variables and compatible with `⊗` (BSW-F (3.5)–(3.6)). Prove that two monoidal
  superfunctors with such interchanges extend uniquely to the product. In the graded variant
  `⊙_(2d)` the elementary two-colour crossings carry opposite degrees (BSW-F (4.26)).
- **Localization** of a presented strict monoidal supercategory at a family of even morphisms.
  In the graded case adjoin an inverse of opposite degree to each homogeneous morphism.
  Prove the universal property for monoidal superfunctors and for actions of the localized product.
- **Free symmetric monoidal supercategory on an algebra.** For a graded superalgebra `A`, the free
  strict symmetric graded monoidal supercategory on an object `↑` with a homomorphism `A → End(↑)`,
  and its universal property (BSW-F §3).

*Needs:* Layer 5.

## Downstream consumers

- **HeisenbergCategories** uses Layers 0, 2 and 4–6 for labelled diagrams, module actions and
  comultiplications into localized symmetric products. The degenerate graded Karoubi envelope has
  a Grothendieck ring over `ℤ_π[q,q⁻¹]`.
- Super Kac–Moody 2-categories and odd categorification use Layer 3.

## Scope and ownership

This roadmap owns superspaces and superalgebras beyond Mathlib, supercategories,
`Π`-supercategories and their envelopes, the BE comparison theorems, monoidal supercategories and
2-supercategories, gradings, super Karoubi envelopes and Grothendieck groups, presentations and
string diagrams with parities, duals and pivotality in bicategories, module supercategories,
symmetric products, localization and free symmetric monoidal supercategories. The purely even
Kac–Moody presentation is TwoKacMoodyAlgebras'. Super Kac–Moody 2-categories, odd nilHecke algebras
and odd symmetric functions are outside this roadmap.

## Exact supplier contracts

### From Mathlib

`GradedAlgebra`, `GradedTensorProduct`, `DirectSum`, `Bicategory`, `MonoidalCategory`,
`Pseudofunctor`, `Karoubi`, `Mat_`.

### From TwoKacMoodyAlgebras (#4043)

§§0.2–0.3: presentations of linear 2-categories, which Layer 5 extends to parities.

### From DiagrammaticCoherence

Layer 2 supplies planar coherence.

### From GrothendieckEulerForms

Layer 2 supplies split Grothendieck groups.

### Existing formalizations

[string-diagrams-lean](https://github.com/apellis/string-diagrams-lean) (A. P. Ellis; integration
permitted by its author) formalizes BE §§1–6 and most of the appendix, over a commutative ring:
- Layer 0: `StringDiagrams.Super.{SVec, SVecBraided, SVecQuotient, Superalgebra, SuperOpposite,
  Superbimodule, BalancedTensor, BimoduleMonoidal}`.
- Layer 1: `…Super.{Parity, Supernatural, PiCategory, Pi, Envelope, EnvelopeAdjunction,
  EnvelopeNaturality, Underlying, Associated, PiCatD1, PiCatE1, BoxProduct}`.
- Layer 2: `…Super.{Monoidal, EndMonoidal, MonoidalPi, MonoidalEnvelope, MonoidalUniversal,
  MonoidalAssociated, MonoidalPiCat}`.
- Layer 3: `…Super.{TwoSCat, TwoEnvelope*, PiTwo*, PiTwoCategory, AssociatedTwo*, PiCatAssociated,
  SBim}`.
- Layer 4: `…Super.{Graded*, GSCat*, BoxProductGraded, QEnvelope, QPi*, SKar*, K0*, KrullSchmidt*}`.
- Layer 5: the core modules `StringDiagrams.{Signature, Syntax, Presentation, Interpretation,
  Interchange, Horizontal, Grading, Monoidal}`, `LayerMap.*` and `Biadjunction.*`.

Its README records the sign errata adopted in Conventions. Layer 6 (symmetric products,
localization, free symmetric monoidal supercategories) has no counterpart there. Compare its
interfaces with Mathlib's monoidal and bicategory classes when integrating: it states the super
interchange law as separate `Prop` classes over Mathlib's `MonoidalCategoryStruct` and
`BicategoryStruct`.

## References

- J. Brundan and A. P. Ellis, *Monoidal supercategories*, Comm. Math. Phys. 351 (2017), 1045–1089,
  [Corrected text, arXiv:1603.05928v3](https://arxiv.org/abs/1603.05928v3).
- J. Brundan, A. Savage and B. Webster, *Foundations of Frobenius Heisenberg categories*,
  J. Algebra 578 (2021), 115–185, §§2–4, 6. [Corrected text, arXiv:2007.01642v3](https://arxiv.org/abs/2007.01642v3)
