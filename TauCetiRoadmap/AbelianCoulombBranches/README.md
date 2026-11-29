# Roadmap: algebraic and quantized Coulomb branches of torus gauge theories

**Summary.** Let `T` be a complex algebraic torus acting on a finite-dimensional
representation `N = ⊕_j ℂ_(χ_j)`. Its cohomological Coulomb branch has a
concrete algebra: over `Sym(t*)` it has monopole symbols `r^λ` indexed by
cocharacters `λ ∈ X_*(T)`, and their product is determined by Euler factors
of the weights. This roadmap constructs that algebra directly, proves its
torus BFN convolution interpretation and its `ℏ`-quantization, and develops
its basic commutative algebra and Poisson theory. For `T = ℂ×` and `m`
copies of the standard weight, the Coulomb branch is the surface
`xy = z^m`; at `m = 1` it is the smooth plane. EquivariantIntersectionTheory
supplies equivariant Chow operations used to model the torus convolution.
BFNCoulombBranches will use the abelian algebra as its localization
target; QuantizedHiggsCoulombTraces uses its rank-one quantization.

Layer 0 fixes torus weights and the Euler cocycle. Layer 1 builds the
commutative monopole algebra and its geometry. Layer 2 constructs the
torus BFN space and proves the comparison. Layer 3 builds the
quantization and semiclassical Poisson bracket.

## Conventions

- Work over `ℂ`. `T` is a split torus of rank `r`, with character lattice
  `X*(T)`, cocharacter lattice `X_*(T)` and perfect pairing
  `⟨χ,λ⟩ ∈ ℤ`. Write `S = Sym_ℂ(t*)`, with each `χ_j` viewed as a
  degree-two element. Repeated and zero weights are allowed and counted
  with multiplicity.
- For `a,b ∈ ℤ` put `d(a,b) = max(a,0)+max(b,0)−max(a+b,0)`.
  Set `c(λ,μ) = ∏_j χ_j^(d(⟨χ_j,λ⟩,⟨χ_j,μ⟩))`.
  This fixes the orientation of monopole classes; replacing every
  `λ` by `−λ` gives an isomorphic opposite convention, but formulae
  in this roadmap use `c` as written.
- The cohomological algebra is `A(T,N) = ⊕_(λ∈X_*(T)) S r^λ`, with
  `r^λ r^μ = c(λ,μ)r^(λ+μ)` and `r^0 = 1`. Its spectrum is the
  affine Coulomb branch. The quantized algebra is an algebra over
  `ℂ[ℏ]` specializing to `A(T,N)` at `ℏ = 0`; it is not defined by
  a formal deformation alone.

## Layer 0: torus weights and the Euler cocycle

Construct character and cocharacter lattices, weight decompositions
of rational torus representations, and the polynomial ring `S` with
its grading. Prove `d(a,b) ≥ 0`, symmetry, normalization at zero and
the cocycle identity
`d(a,b)+d(a+b,c) = d(b,c)+d(a,b+c)`.
Hence prove `c(λ,μ)c(λ+μ,ν) = c(μ,ν)c(λ,μ+ν)`.
Prove naturality under lattice isomorphisms, direct sums of
representations and extension by a trivial weight. *Needs:* Mathlib
finitely generated abelian groups, symmetric algebras and torus
representations; ReductiveGroups torus character/cocharacter APIs.

**Checks.** `d(1,−1)=1`, `d(1,1)=0`, and a zero weight contributes
the factor `1`, never `0^0` as an undefined algebra element.

## Layer 1: the monopole algebra and affine geometry

Define `A(T,N)` from the direct sum and product above. Prove
associativity, commutativity, the unit and its natural grading.
Show it is a domain and is finitely generated for a finite
weight list. Prove the needed lattice-point finiteness lemma
for rational polyhedral cones, decompose the cocharacter lattice
into the finitely many cones cut out by the weights, and use
their affine semigroups. Construct the localization
`A(T,N)[(∏_(χ_j≠0) χ_j)⁻¹] ≅ S[(∏_(χ_j≠0) χ_j)⁻¹][X_*(T)]`
by sending `r^λ` to an explicit Euler-factor multiple of the
group-algebra monomial; prove the choice and the inverse.
Construct the natural action of torus automorphisms preserving
the weight multiset. *Needs:* Layer 0; Mathlib monoid algebras,
localization and rational polyhedral cones.

**Checks.** For `T = ℂ×`, `N = ℂ^m` of weight one, setting
`x = r^1`, `y = r^(−1)` and `z = χ` gives `xy = z^m`.
For `N = 0`, `A(T,0) = S[X_*(T)]`; there is no Euler factor.

## Layer 2: torus BFN convolution

Construct the affine Grassmannian of `T` as the discrete cocharacter
lattice and the torus BFN correspondence space `R_(T,N)` as pairs
of a cocharacter component and a section of the associated loop
lattice satisfying the regularity condition. Give finite-dimensional
approximations to its strata and define their equivariant Chow or
Borel–Moore classes. Construct the refined pullback and excess
intersection formula for the regular embeddings in these
approximations, using the Gysin maps and Euler classes of
EquivariantIntersectionTheory. Form convolution using the two-step correspondence and
prove associativity by the three-step correspondence. Compute
the intersection excess on components `λ,μ` and show that
convolution of fundamental classes is exactly
`[R_λ] ⋆ [R_μ] = c(λ,μ)[R_(λ+μ)]`.
Thus identify the BFN convolution algebra with `A(T,N)` as an
`S`-algebra, including direct sums and change of torus.
*Needs:* Layers 0–1; EquivariantIntersectionTheory's equivariant
Chow groups, localization and excess-intersection operations;
SchemeAndStackFoundations for algebraic torus actions.

## Layer 3: loop rotation and quantization

Add loop rotation with equivariant parameter `ℏ` to the finite
approximations of Layer 2 and construct their associative
convolution algebra `A_ℏ(T,N)`. Compute the ordered Euler-factor
products on monopole classes; state the resulting formula with
its shift by `ℏ`, and prove flatness over `ℂ[ℏ]` and the
specialization `A_ℏ/(ℏ) ≅ A(T,N)`. Define the Poisson bracket
`{a,b} = (ãb̃−b̃ã)/ℏ mod ℏ`, prove independence of lifts,
Leibniz and Jacobi, and compute it on `S` and the monopole
generators. Compare the rank-one quantization with the standard
generalized Weyl algebra presentation. *Needs:* Layers 1–2;
EquivariantIntersectionTheory with the extra `ℂ×` rotation action.

**Check.** In the rank-one weight-one example the commutator of
the two monopole generators is nonzero to first order in `ℏ`,
while the specialization at `ℏ=0` is the commutative plane.

## Scope and ownership

This roadmap owns the torus case of cohomological and quantized
Coulomb branches, including its direct algebraic presentation and
its convolution comparison. BFNCoulombBranches owns nonabelian
gauge groups, Weyl abelianization and gluing. CoulombGeometry
owns toric blowups, leaves and slices. K-theoretic and elliptic
Coulomb branches require separate coefficient and convolution
roadmaps; they are not inferred from the cohomological formula.

## Exact supplier contracts

### From ReductiveGroups and SchemeAndStackFoundations

Use algebraic tori, character/cocharacter lattices, rational
representations and quotient/action geometry. The loop-lattice
and torus affine-Grassmannian construction are targets here.

### From EquivariantIntersectionTheory

Use equivariant Chow groups, Gysin maps, proper pushforward,
localization and Chern classes for the finite approximations.
This roadmap constructs the needed refined/excess formula, ind-limit and its
convolution product rather than assuming a general BFN algebra.

### From Mathlib

Use finitely generated abelian groups, graded direct sums,
polynomial and monoid algebras, localization, affine semigroups
and Poisson algebras where their APIs exist.

## References

- A. Braverman, M. Finkelberg and H. Nakajima, *Towards a
  mathematical definition of Coulomb branches of 3-dimensional
  N=4 gauge theories, II*, Adv. Theor. Math. Phys. 22 (2018),
  1071–1147.
- H. Nakajima, *Introduction to a provisional mathematical
  definition of Coulomb branches of 3-dimensional N=4 gauge
  theories*, arXiv:1706.05154.
- B. Webster, *On the geometry of Coulomb branches*,
  arXiv:2607.15177.
