# Roadmap: monoidal supercategories

**Summary.** A *supercategory* is a category enriched in super modules: every Hom space is
`ℤ/2`-graded and composition is even. In a *monoidal supercategory* the tensor product of morphisms
obeys the super interchange law, `(f ⊗ g) ∘ (h ⊗ k) = (−1)^(|g||h|) (f ∘ h) ⊗ (g ∘ k)`. So sliding an
odd morphism past another changes a sign, and string diagrams are invariant only up to those signs.
These categories carry every diagrammatic categorification with odd generators: Frobenius
superalgebras in Frobenius Heisenberg categories, Clifford algebras in isomeric categorification, odd nilHecke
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
  `Π` and an isomorphism `ξ : Π² ≅ id`. The associated-supercategory construction inverts this:
  the 2-supercategory of `Π`-supercategories is 2-superequivalent to the 2-supercategory
  `D₂(Π-ℭ𝔞𝔱)` associated to the 2-category of `Π`-categories (BE Corollary 5.6).
- *Monoidal versions* (BE Theorem 1.15). The same comparison holds for monoidal `Π`-supercategories
  and monoidal `Π`-categories, as an equivalence of categories. The `Π`-envelope of a monoidal
  supercategory is monoidal, with BE's sign formula. Monoidal superfunctors extend along `A → A_π`
  uniquely up to unique isomorphism.
- *2-supercategories* (BE Theorems 4.9 and 5.5, Lemma 5.4). For strict targets, restriction along
  the envelope is a superequivalence of hom supercategories. The associated-`Π`-2-supercategory
  construction is compatible with 2-natural transformations. BE's global 2-adjunction and
  2-equivalence are not used, because 2-natural transformations do not form a 2-category
  (Conventions, Layer 3). This is the setting for super Kac–Moody 2-categories.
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
- **Signs.** BE's signs are used, with `ξ = ζζ` (BE Definition 1.7), except in three places, each
  stated in full in the layer that builds it:
  - odd ∘ odd in the associated `Π`-supercategory (Layer 1) is `ĝ ∘ f̂ = −ξ_ν ∘ Πg ∘ f`; BE (5.2)
    prints `ξ_ν ∘ Πg ∘ f`. The proof of BE Lemma 5.1 uses `ζ_(Πν) ∘ Πg = −g ∘ ζ_μ` for the even
    morphism `g : μ → Πν`, whereas supernaturality of `ζ` gives `ζ_(Πν) ∘ Πg = g ∘ ζ_μ`.
  - in the associated `Π`-2-supercategory (Layer 3), odd ∘ odd vertical composition is
    `−ξ_μ H ∘ π_μ y ∘ x` (the proof of BE Lemma 5.4 prints `ξ_μ H ∘ π_μ y ∘ x`, following (5.2)),
    and odd–odd horizontal composition is `ξ_ν KH ∘ π_ν (β_(ν,μ))⁻¹_K H ∘ yx` (BE prints a leading
    `−` after (5.5)). The proof of Lemma 5.4 uses `−ζ_ν K ζ_μ H ∘ yx = (ζ_ν K ∘ y)(ζ_μ H ∘ x)`; the
    super interchange law gives `+`, as `y` is even.
  - BE Definition 2.2(iii) and Theorem 5.5 state that 2-supercategories, 2-superfunctors and
    2-natural transformations, and the `Π`-versions, form (strict) 2-categories `2-𝔖ℭ𝔄𝔗`,
    `Π-2-𝔖ℭ𝔄𝔗` and `Π-2-ℭ𝔄𝔗`. With 2-natural transformations as 2-morphisms the interchange law fails
    (Layer 3, Check). Layer 3 states the data of a 2-natural transformation, the operations on them
    that are used, and the form of BE Theorem 5.5 that is proved.

  BE's printed signs in the constructions (5.2) and (5.5) are those of the same constructions
  applied to `(Π, −ξ)`, resp. `(π, β, −ξ)`. With the signs above, BE Lemmas 5.1 and 5.4, Theorem
  5.3 and the equivalences (2) of Theorems 1.9 and 1.15 hold as printed. The printed and corrected
  signs agree when `2 = 0`; the Checks of Layers 1 and 3 separate them over `ℤ`.

## Layer 0: superspaces and superalgebras (MSC0)

- **Superspaces** (BE Example 1.2): `SVec` and its symmetric braiding (BE §1.2); quotients by
  graded submodules; finite-dimensional superspaces over a field; graded superdimension
  `Σ q^n π^r dim V_(n,r)`.
- **Superalgebras** (BE Example 1.2(ii)) as one-object supercategories; super-opposites (BE Remark
  1.3); the unit supercategory `I`.
- **Superbimodules** (BE Example 1.2(iii), 1.5(i)): `(A, B)`-superbimodules with homomorphisms
  `f(avb) = (−1)^(|f||a|) a f(v) b`; the balanced tensor product over a superalgebra; `A-SMod-A` as
  a monoidal supercategory.
- **Symmetric Frobenius superalgebras** over `k`. Such an `A` is free of finite rank, possibly with
  an integer grading. It carries a homogeneous supersymmetric trace whose pairing is **perfect**, so
  `A` has dual homogeneous bases. Nondegeneracy is not enough over a ring. HeisenbergCategories uses
  the case of an even trace of degree `−2d`. Construct the basis-independent Casimir tensor. Two even
  homogeneous traces of the same degree differ by a degree-zero even central unit.
- **Symmetric superalgebra.** Construct the symmetric algebra in supermodules as the quotient of the
  tensor algebra by the Koszul commutators and the squares of odd elements. Give its universal
  property for parity-preserving maps to supercommutative algebras, in which odd elements square to
  zero. Away from characteristic two the squares follow from the commutators. In characteristic two
  they do not: the quotient by the commutators alone is a polynomial algebra on odd generators.
  Allow an independent integer grading. Give scalar extension and its universal property, also
  for supermodules over a supercommutative base.

*Needs:* Mathlib `GradedAlgebra`, `GradedTensorProduct`, `DirectSum`, `ZMod 2`.

**Check.** Over `ℤ`, in `Λ(ξ) ⊗ Λ(ξ)`, `ξ` odd, `(ξ ⊗ 1)(1 ⊗ ξ) = ξ ⊗ ξ` and
`(1 ⊗ ξ)(ξ ⊗ 1) = −ξ ⊗ ξ ≠ ξ ⊗ ξ`. Without the Koszul sign both would be `ξ ⊗ ξ`; over a ring with
`2 = 0` the two products agree.

## Layer 1: supercategories, `Π`-supercategories and envelopes (MSC1)

- **Supercategories** (BE Definition 1.1): superfunctors; supernatural transformations, even or odd,
  and their parity components; superequivalences; the underlying category of even morphisms; the
  product `A ⊠ B` (BE after Example 1.2) and the opposite supercategory with
  `g^op ∘ f^op = (−1)^(|f||g|)(f ∘ g)^op`.
- **`Π`-categories and `Π`-supercategories** (BE Definitions 1.6, 1.7): `ξ = ζζ`, `Πζ = −ζΠ`
  (BE Corollary 3.3(i)), and the other formulas of BE Corollary 3.3.
- **`Π`-envelope** (BE Definition 1.10, as printed). `A_π` has objects `Π^a λ` (`a ∈ ℤ/2`) and
  `Hom(Π^a λ, Π^b μ) = Π^(a+b) Hom(λ, μ)`: a homogeneous `f : λ → μ` gives `f^b_a : Π^a λ → Π^b μ` of
  parity `|f| + a + b`, and for `g : λ → μ`, `f : μ → ν`, `f^c_b ∘ g^b_a = (f ∘ g)^c_a`. `Π(Π^a λ) = Π^(a+1) λ` and
  `ζ_(Π^a λ) = (1_λ)^a_(a+1)`, so `Π(f^b_a) = (−1)^(|f|+a+b) f^(b+1)_(a+1)` and `ζζ = −1`. **Lemma**
  (BE Lemma 4.1): `J : A → A_π` is a superequivalence if and only if `A` is `Π`-complete.
  **Theorem** (BE Theorem 4.3): extension along `J` is a superequivalence `ℋom(A, νB) ≃ ℋom(A_π, B)`,
  natural in `A` and `B`.
- **Associated `Π`-supercategory** (BE (5.1)–(5.2), Lemma 5.1; sign of Conventions). `E₁` sends
  `(A, Π, ζ)` to `(A̲, Π̲, ζζ)` and a superfunctor `F` to `(F̲, β_F)`, with
  `β_F = −ζ_B F ζ_A⁻¹ : Π_B F ⇒ F Π_A`. For a `Π`-category `(A, Π, ξ)`, `D₁A = Â` has the objects
  of `A`, `Hom_Â(λ, μ)_0̄ = Hom_A(λ, μ)` and `Hom_Â(λ, μ)_1̄ = Hom_A(λ, Πμ)`; write `f̂` for `f`
  viewed in `Â`. For homogeneous `f̂ : λ → μ` and `ĝ : μ → ν`, `ĝ ∘ f̂` is given by `g ∘ f` if `f̂` is
  even, by `Πg ∘ f : λ → Πν` if `f̂` is odd and `ĝ` even, and by `−ξ_ν ∘ Πg ∘ f : λ → ν` if both are
  odd. `Π̂ = Π` on objects, `Π̂f̂` is given by `(−1)^|f̂| Πf`, and the odd `ζ̂_λ : Πλ → λ` by
  `1_(Πλ)`. `D₁(F, β_F)` sends `f̂` to the morphism given by `Ff` if `f̂` is even and by
  `(β_F)⁻¹_μ ∘ Ff` if it is odd. **Lemma** (BE Lemma 5.1): `E₁D₁ = I`, and `T_A : D₁E₁A → A`, the
  identity on objects with `f̂ ↦ f` (even) and `f̂ ↦ ζ_μ ∘ f` (odd), is an isomorphism of
  supercategories with `F T_A = T_B (D₁E₁F)`.

*Needs:* Layer 0; Mathlib bicategories and pseudofunctors.

**Check.** Over a field, `k` and `Πk` are isomorphic in the `Π`-envelope of `SVec` by an odd
isomorphism but not by an even one.

**Check.** In `Â`, `ζ̂_λ ∘ Π̂ζ̂_λ = ξ_λ`, so `E₁D₁A = A`; BE's printed odd ∘ odd rule gives `−ξ_λ`. For
the `Π`-category of free `ℤ`-superspaces of finite rank and even maps (BE Example 1.8, `ξ = −1`) and
`λ = ℤ`, the two rules give `−1` and `1`. They agree whenever `2 = 0`.

## Layer 2: monoidal supercategories (MSC2)

- **Monoidal supercategories** (BE §1): the super interchange law, strictness, and monoidal
  superfunctors. `End(A)` is a strict monoidal supercategory (BE Example 1.5(ii)).
- **Monoidal `Π`-supercategories and `Π`-categories** (BE Definitions 1.12–1.14).
- **Theorem** (BE Definition 1.16, Theorem 1.15). The `Π`-envelope of a monoidal supercategory is
  monoidal, with `f^b_a ⊗ g^d_c = (−1)^(a|g| + |f|d + ad + ac) (f ⊗ g)^(b+d)_(a+c)`. For a monoidal
  `Π`-supercategory target, restriction along `J` is an equivalence of categories of monoidal
  superfunctors. That is the content of BE's 2-adjunction. So an extension along `J` exists and is
  unique up to a unique monoidal isomorphism restricting to the identity, but it is not unique on
  the nose. For example, on the envelope of the unit supercategory over `ℚ`, the identity and the
  functor multiplying each homogeneous `f` by `(−1)^|f|` both extend the inclusion. The 2-categories
  `Π-SMon` and `Π-Mon` are equivalent.

*Needs:* Layer 1.

**Check.** For odd endomorphisms `f, g` of the unit, `f ⊗ g = −g ⊗ f`. A nonzero witness: for the
one-object supercategory `A` with endomorphism superalgebra the exterior algebra `Λ_ℤ(f, g)` on odd
`f, g`, these are odd endomorphisms of the unit `I` of `End(A)` with `f ⊗ g = fg` and `g ⊗ f = −fg`,
which differ since `2fg ≠ 0`.

## Layer 3: 2-supercategories (MSC3)

- **2-supercategories** (BE Definition 2.2): 2-superfunctors, 2-natural transformations,
  supermodifications, and superequivalences in the two formulations given in the prose after
  BE Definition 2.2, with the super Whitehead theorem relating them. `𝔖𝔅𝔦𝔪`, the 2-supercategory of superalgebras and superbimodules
  (BE §2).
- **Data of a 2-natural transformation** (BE Definition 2.2(iii); oplax). For 2-superfunctors
  `ℝ, 𝕊 : 𝔄 → 𝔅`, `(X, x) : ℝ ⇒ 𝕊` consists of 1-morphisms `X_λ : ℝλ → 𝕊λ` and even supernatural
  transformations `x_(μ,λ) : X_μ (ℝ −) ⇒ (𝕊 −) X_λ` of superfunctors
  `ℋom_𝔄(λ, μ) → ℋom_𝔅(ℝλ, 𝕊μ)`. So `(x_(μ,λ))_F : X_μ (ℝF) ⇒ (𝕊F) X_λ` is even, and
  `(x_(μ,λ))_G ∘ X_μ (ℝφ) = (𝕊φ) X_λ ∘ (x_(μ,λ))_F` for `φ : F ⇒ G` of either parity. For `𝔅` strict
  the axioms of BE Definition 2.2(iii) read, with `c^ℝ, i^ℝ` and `c^𝕊, i^𝕊` the compositors and
  unitors of `ℝ` and `𝕊`,
  `(x_(ν,λ))_(GF) ∘ X_ν c^ℝ_(G,F) = c^𝕊_(G,F) X_λ ∘ (𝕊G)(x_(μ,λ))_F ∘ (x_(ν,μ))_G (ℝF)` and
  `(x_(λ,λ))_(1_λ) ∘ X_λ i^ℝ = i^𝕊 X_λ`; `(X, x)` is strong if every `x_(μ,λ)` is invertible. For
  `𝔅` strict, `(X, x)` followed by `(Y, y) : 𝕊 ⇒ 𝕋` is
  `(Y_λ X_λ, (y_(μ,λ))_F X_λ ∘ Y_μ (x_(μ,λ))_F)`, and the whiskerings by 2-superfunctors
  `ℙ : 𝔅 → ℭ` and `ℚ : 𝔇 → 𝔄` are `(ℙX_λ, (c^ℙ_(𝕊F, X_λ))⁻¹ ∘ ℙ(x_(μ,λ))_F ∘ c^ℙ_(X_μ, ℝF))` and
  `(X_(ℚλ), (x_(ℚμ,ℚλ))_(ℚF))`. For weak `𝔅`, such as `𝔖𝔅𝔦𝔪`, state a separate target with the
  associators and unitors inserted: the unit axiom reads
  `(x_(λ,λ))_(1_λ) ∘ X_λ i^ℝ = i^𝕊 X_λ ∘ l_(X_λ)⁻¹ ∘ r_(X_λ)`, the identity transformation of `ℝ` has
  cells `r_(ℝF)⁻¹ ∘ l_(ℝF)`, and vertical composition is associative and unital up to even
  invertible supermodifications. These composites and
  whiskerings, with their identities, are the structure on 2-natural transformations that this
  roadmap uses. They do not make 2-supercategories, 2-superfunctors and 2-natural transformations
  a 2-category: the two composites of whiskerings that interchange would identify differ in
  general (Check).
- **`Π`-2-supercategories** (BE Definition 3.1). The `Π`-envelope of a 2-supercategory (BE
  Definition 4.4 with (4.3)–(4.4)): vertical composition is that of Layer 1 applied homwise,
  horizontal composition is `y^d_b x^c_a = (−1)^(b|x| + |y|c + bc + ab) (yx)^(c+d)_(a+b)`
  (BE (4.4), as printed), and `ζζ = −1`. The interchange law is BE Lemma 4.5, and the canonical
  embedding is a 2-superequivalence if and only if `𝔄` is `Π`-complete (BE Lemma 4.6). Its universal property:
  BE Lemma 4.7 gives the extension data, and BE Theorem 4.9 the equivalence of hom
  supercategories for strict targets, compatible with the composites and whiskerings above. The
  last sentence of Theorem 4.9, a global strict 2-adjunction, has the interchange problem of
  the previous bullet and is not used. Extend the extension map to supermodifications, as BE
  Remark 4.10 proposes. Keep the object components, and check the modification square on shifted
  1-morphisms by the conjugation that defines the extended structure cells. Moving a homogeneous
  modification past the odd conjugating cell gives the same Koszul sign on both sides.
  Restriction along `𝕁 : 𝔄 → 𝔄_π` inverts it componentwise. Then, for strict `𝔅`, extension is a
  2-superequivalence `𝔥𝔬𝔪(𝔄, ν𝔅) → 𝔥𝔬𝔪(𝔄_π, 𝔅)`, with restriction as a quasi-inverse.
- **`Π`-2-categories** (BE Definition 5.2) and the **associated `Π`-2-supercategory** (BE
  (5.4)–(5.5), Lemma 5.4; signs of Conventions). `E₂` sends `(𝔄, π, ζ)` to `(𝔄̲, π, β, ζζ)`, with `β`
  of BE Lemma 3.2, and acts on 2-superfunctors as printed in BE after (5.4). For a strict
  `Π`-2-category `(𝔄, π, β, ξ)`, `D₂𝔄 = 𝔄̂` has the objects and 1-morphisms of `𝔄`, and
  `ℋom_𝔄̂(λ, μ) = D₁ ℋom_𝔄(λ, μ)` for `Π = π_μ −` and `ξ = ξ_μ −` (Layer 1). So
  `Hom_𝔄̂(F, G)_1̄ = Hom_𝔄(F, π_μ G)`, and for odd `x̂ : F ⇒ G`, `ŷ : G ⇒ H` given by
  `x : F ⇒ π_μ G`, `y : G ⇒ π_μ H`, `ŷ ∘ x̂` is given by `−ξ_μ H ∘ π_μ y ∘ x`. For homogeneous
  `x̂ : F ⇒ H` and `ŷ : G ⇒ K`, with `F, H : λ → μ` and `G, K : μ → ν`, the horizontal composite
  `ŷx̂ : GF ⇒ KH` is given by `yx` if `x̂` is even (for odd `ŷ`, `yx : GF ⇒ π_ν KH` represents
  the odd 2-cell); by
  `(β_(ν,μ))⁻¹_K H ∘ yx : GF ⇒ K π_μ H ⇒ π_ν KH` if `x̂` is odd (`x : F ⇒ π_μ H`) and `ŷ` even; and by
  `ξ_ν KH ∘ π_ν (β_(ν,μ))⁻¹_K H ∘ yx : GF ⇒ π_ν K π_μ H ⇒ π_ν² KH ⇒ KH` if both are odd
  (`y : G ⇒ π_ν K`). The odd `ζ̂_λ : π_λ ⇒ 1_λ` is given by `1_(π_λ)`, and `D₂` on `Π`-2-functors is
  as printed in BE after (5.5). **Lemma** (BE Lemma 5.4): `E₂D₂ = I`, and `𝕋_𝔄 : D₂E₂𝔄 → 𝔄`, the
  identity on objects and 1-morphisms with `x̂ ↦ x` (even) and `x̂ ↦ ζ_μ G ∘ x` (odd), is an
  isomorphism of 2-supercategories with `ℝ𝕋_𝔄 = 𝕋_𝔅 (D₂E₂ℝ)`. For a `Π`-2-natural
  transformation `u : ℝ ⇒ 𝕊`, the prewhiskering of `u` by `𝕋_𝔄` equals the postwhiskering of
  `D₂E₂u` by `𝕋_𝔅`: both have the same components and even structure cells, since `𝕋` fixes
  1-morphisms and even 2-morphisms. Here a `Π`-2-natural transformation also satisfies the
  parity coherence of BE Definition 5.2(iii),
  `(x_(λ,λ))_(π_λ) ∘ X_λ j^ℝ_λ ∘ (β_(𝕊λ,ℝλ))_(X_λ) = j^𝕊_λ X_λ : π_(𝕊λ) X_λ ⇒ (𝕊π_λ) X_λ`, with `j`
  the parity structure of the `Π`-2-functors. These constructions are for strict `𝔄`; in the
  weak case `ξ_μ H` reaches `H` only through the left unitor. So `Π-2-Cat ≃ Π-2-SCat`.
- **Comparison theorems.** **Theorem** (BE Theorem 5.3): `𝔻₁ : Π-ℭ𝔞𝔱 → E₂(Π-𝔖ℭ𝔞𝔱)`, which is
  `D₁` on objects and 1-morphisms and sends a `Π`-natural transformation `y` to `ŷ`, `ŷ_λ = y_λ`,
  and `𝔼₁`, which is `E₁` and sends `x` to `x̲`, are strict `Π`-2-functors with `𝔼₁𝔻₁ = 𝕀` and
  `𝔻₁𝔼₁ ≅ 𝕀` by `(T, 1)`. **Theorem** (BE Theorem 5.5, stated for the composites and whiskerings
  above): `𝔻₂` and `𝔼₂` are `D₂` and `E₂` on objects and 1-morphisms; `𝔻₂(Y, y) = (Y, y)` is a
  bijection from `Π`-2-natural transformations `ℝ ⇒ 𝕊` to 2-natural transformations `D₂ℝ ⇒ D₂𝕊`
  with inverse `𝔼₂`, and both preserve identities, composites and whiskerings. **Corollary** (BE
  Corollary 5.6, which prints `Π-2-𝔖ℭ𝔞𝔱` and `Π-2-ℭ𝔞𝔱̂`): `Π-𝔖ℭ𝔞𝔱` is 2-superequivalent to
  `D₂(Π-ℭ𝔞𝔱)`. Apply `D₂` to BE Theorem 5.3 and use `𝕋` on the strict `Π`-2-supercategory of
  `Π`-supercategories; this is the reading of BE's own proof.

*Needs:* Layers 1–2.

**Check.** In `𝔄̂`, `ζ̂_λ ζ̂_λ = ξ_λ`, using `(β_(λ,λ))_(1_λ) = 1`, so `E₂D₂𝔄 = 𝔄`; BE's printed
odd–odd horizontal sign gives `−ξ_λ`. For the one-object `Π`-2-category of free `ℤ`-superspaces of
finite rank and even maps (`π = Πℤ`, `ξ = −1`) the two rules give `−1` and `1`; they agree whenever
`2 = 0`. With the corrected rules `𝕋` preserves composites of odd 2-morphisms: by the super
interchange law, `(ζ_ν K ∘ y)(ζ_μ H ∘ x) = ζ_ν K ζ_μ H ∘ yx` because `y` is even.

**Check.** Let `𝔄` be the strict 2-supercategory with one object, 1-morphisms the elements of `S₃`
composed by multiplication, and every space of 2-morphisms zero. Each `m ∈ S₃`, with `x = 0`, is a
strong 2-natural transformation `𝕀 ⇒ 𝕀`. For `mn ≠ nm`, `m` followed by `n` and `n` followed by
`m` have components `nm ≠ mn`; in a 2-category both would equal the horizontal composite of `m` and
`n`.

## Layer 4: gradings, Karoubi envelopes and Grothendieck groups (MSC4)

- **Graded supercategories** (BE §6), the graded product `⊠` and the monoidal category `GSCat`. The
  `(Q, Π)`-envelope with grading shifts `Q^m` (BE Definition 6.8; also Brundan–Savage–Webster,
  *Foundations of Frobenius Heisenberg categories* (cited as BSW-F), Definitions 2.1–2.2), and the
  graded forms of Layers 1–3.
- **Super Karoubi envelopes** (BE §1.5, Example 1.17). `SKar(A) = Kar(A̲_π)`, the additive Karoubi
  envelope of the category of even morphisms of `A_π`; for graded `A`, `GSKar(A) = Kar(A̲_(q,π))`, the
  additive Karoubi envelope of the category of even degree-zero morphisms of `A_(q,π)` (BE §6). Both
  are additive and idempotent complete and carry the parity shift; `GSKar(A)` also carries `Q`;
  both are monoidal when `A` is.
  `SKar(I) ≃ SVec_fd` over a field, monoidally.
  `SKar(A)` for a superalgebra `A` is equivalent to finitely generated projective right
  `A`-supermodules and even homomorphisms. For a small supercategory `𝒞` form its locally unital
  superalgebra with corners `1_Y B 1_X = Hom(X,Y)`. Sending `X` to `1_X B` extends to equivalences of
  supercategories from `Kar(𝒞_π)` to finite projective right supermodules and from `Kar(𝒞_(q,π))` to
  graded projectives in the graded case (BSW-F (2.11)–(2.12)); here `Kar` of a supercategory is the
  completion of its additive envelope at homogeneous idempotents, with all morphisms (BSW-F §2).
- **Grothendieck groups** (BE §§1.5, 6). Split `K₀` of `SKar(A)`, resp. `GSKar(A)`, so objects are
  identified only along even (degree-zero) isomorphisms; `[X ⊕ Y] = [X] + [Y]`, `[ΠX] = π[X]`
  and, in the graded case, `[QX] = q[X]`, as a `ℤ_π`-module, resp. `ℤ_π[q, q⁻¹]`-module. For
  monoidal `A` it is a ring with `[X][Y] = [X ⊗ Y]`, biadditive. GrothendieckEulerForms supplies
  the split group (§2.1) and the integer shift action (§2.6); the commuting parity involution
  is built here. BSW-F §2 writes `K₀(Kar(𝒞_(q,π)))` for the split `K₀` of the even degree-zero
  subcategory of its supercategory `Kar(𝒞_(q,π))`; that subcategory is `GSKar(𝒞)`. Krull–Schmidt for
  Hom-finite supercategories with parity.

*Needs:* Layers 1–3; GrothendieckEulerForms §§2.1, 2.6.

**Check.** Over a field, `K₀(SKar(I)) = ℤ_π` with `[k^(m|n)] = m + nπ`, and, for the purely even
degree-zero graded unit `I`, `K₀(GSKar(I)) = ℤ_π[q, q⁻¹]` with `[Q^m Π^a k] = q^m π^a`: the
multiplicities of the one-dimensional objects indexed by (degree, parity) are independent. If
instead classes were taken in the additive Karoubi completion of the full graded supercategory
`I_(q,π)`, along all homogeneous isomorphisms, then `π = q = 1`, since `Πk ≅ k` there by an odd
isomorphism and `Qk ≅ k` by one of nonzero degree.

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

*Needs:* Layers 2–4; TwoKacMoodyAlgebras §§0.2–0.3; DiagrammaticCoherence §§0.1–0.3, 2.1, 4.1, 5.1;
MatesDoubleCategories §M3.3.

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
  comultiplications into localized symmetric products, and the graded super Karoubi envelope for
  its Morita equivalence.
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

### From TwoKacMoodyAlgebras

§§0.2–0.3: presentations of linear 2-categories, which Layer 5 extends to parities.

### From DiagrammaticCoherence

§§0.1–0.3 supply signatures, congruences and interpretations of presentations, and §§2.1, 4.1
and 5.1 the planar, rigid and pivotal coherence theorems, which Layer 5 extends with Koszul signs.

### From MatesDoubleCategories

§M3.3 supplies mates in an arbitrary bicategory and their compatibility with pasting. Pivotal
structures and cyclicity are targets of Layer 5.

### From GrothendieckEulerForms

§2.1 supplies split Grothendieck groups and §2.6 the integer shift action, used in Layer 4; the
parity involution is built there.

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

Its README lists the three departures from BE of Conventions among its errata, and
`…Super.Associated` and `…Super.AssociatedTwo` use the same signs. Layer 6 (symmetric products,
localization, free symmetric monoidal supercategories) has no counterpart there. Compare its
interfaces with Mathlib's monoidal and bicategory classes when integrating: it states the super
interchange law as separate `Prop` classes over Mathlib's `MonoidalCategoryStruct` and
`BicategoryStruct`.

## References

- J. Brundan and A. P. Ellis, *Monoidal supercategories*, Comm. Math. Phys. 351 (2017), 1045–1089,
  [Corrected text, arXiv:1603.05928v3](https://arxiv.org/abs/1603.05928v3).
- J. Brundan, A. Savage and B. Webster, *Foundations of Frobenius Heisenberg categories*,
  J. Algebra 578 (2021), 115–185, §§2–4, 6. [Corrected text, arXiv:2007.01642v3](https://arxiv.org/abs/2007.01642v3)
