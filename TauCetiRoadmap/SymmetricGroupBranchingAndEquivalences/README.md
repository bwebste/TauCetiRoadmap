# Roadmap: symmetric-group branching and block equivalences

**Summary.** Over a splitting field of prime characteristic `p`, residue
induction and restriction for symmetric groups give the level-one affine
type-A crystal. Its vertices are the `p`-restricted partitions for the
socle labels `D_λ` and the `p`-regular partitions for the head labels
`D^μ`. This roadmap identifies these
functors with the cyclotomic KLR action and transports its grading to
classical Specht modules. It factors the level-one Hecke decomposition matrix
in positive characteristic through its characteristic-zero root-of-unity counterpart.
It specializes the affine Scopes chamber theorem
to exact equivalences of symmetric-group blocks and obtains derived
reflection equivalences for blocks in the same affine Weyl orbit.

SymmetricGroupBlocks supplies the classical modules, core labels and defect
theory. BrundanKleshchevIsomorphism supplies the algebra comparison;
TwoKacMoodyAlgebras supplies the 2-category and reflection complexes and
AbelianKacMoodyCategorifications the abelian actions;
FockSpaceCrystals supplies the crystal on partitions and KacMoodyPartII the
abstract crystal `B(Λ_0)`; AffineCategoricalBlocks supplies the
Scopes and RoCK criteria. Layer 0 builds branching and the comparison;
Layer 1 specializes the block equivalences.

## Conventions

Use SymmetricGroupBlocks' left row Specht modules `S^λ` and their duals
`S_λ`, node residues `column−row mod p`, and contragredient duality.
Use both of its simple labellings: `D^μ` is the head of `S^μ` for
`p`-regular `μ`, `D_λ` is the socle of `S^λ` for `p`-restricted `λ`, and
`D_λ ≅ D^{λ′} ⊗ sgn`. The crystal of FockSpaceCrystals is used with its own
signature rule, which names the simples by their lower labels.
Induction is `A_(n+1) ⊗_(A_n) M`.
- Identify `k[𝔖_n]` with the degenerate level-one cyclotomic Hecke
  algebra at charge zero, then with KLR `R_n^(Λ_0)` via
  BrundanKleshchevIsomorphism. Its residue idempotents and degree
  conventions are transported through those specified maps.
- For the graded comparison, follow Ellis's `Categorification.Graded`:
  a grading is a family of submodules with `DirectSum.Decomposition` and
  `SetLike.GradedSMul`, and `(M⟨a⟩)_d = M_(d−a)`.
  Thus `[M⟨1⟩] = q[M]`; when comparing with lie-lean's parameter `v`,
  `q = v⁻¹`. Use `K₀` for the split group of projectives and `G₀` for
  the exact group of finite-dimensional modules, with an explicit comparison
  to the GrothendieckEulerForms APIs. Specializing `q = 1` forgets the grading.


## Layer 0: residue induction, restriction and crystals

Use the additive element `X_(n+1) = Σ_(a=1)^n (a,n+1)` of
SymmetricGroupBlocks §2.1. On restriction it acts on the left.
On induction its natural endomorphism is
`b ⊗ m ↦ b X_(n+1) ⊗ m`. Prove this is well-defined using its
commutation with `A_n`, and split by generalized eigenvalue `i ∈ ℤ/pℤ`.
Construct the residue functors and their adjunctions in the existing
module categories.

Transport the level-one Brundan–Kleshchev isomorphism to these categories.
Give the explicit dictionary for strand positions (zero-indexed in Ellis's
KLR code), residues, dot/crossing signs, cyclotomic relation and duality.
Prove compatibility of the block idempotents with residue-content
idempotents. Identify the Specht modules of SymmetricGroupBlocks Layer 1
with the underlying ungraded level-one cyclotomic Specht modules. Match
the level-one cyclotomic cell modules with the Murphy cell modules of
TypeAHeckeAlgebras. By SymmetricGroupBlocks §1.5 the cell module of `λ`
is then the dual `S_λ` of the polytabloid module `S^λ`. In the terms of
Kleshchev–Mathas–Ram, `S_λ` is the row Specht module and `S^λ` the column
Specht module, although SymmetricGroupBlocks calls `S^λ` the row Specht
module after its row tabloids. Transport the grading, and prove that
evaluating graded decomposition multiplicities at `q = 1` recovers
`[S_λ : D_ν] = d_(λ′,ν′)` for the cell modules and `[S^λ : D^μ] = d_(λ,μ)`
for their duals, as in SymmetricGroupBlocks §§1.4–1.5.

Prove the modular branching rules for Specht filtrations and for
the socle/head of the corresponding functors on simples. In lower labels
the rule is the signature rule of FockSpaceCrystals as stated there:
the socle of the `i`-restriction of `D_λ` is `D_ν` with `ν = ẽ_i λ`, or
zero, and the vertices reached from the empty partition are the
`p`-restricted partitions. Identify this good-node crystal with
`B(Λ_0)` of KacMoodyPartII, and prove that the categorical
`E_i,F_i` and the crystal operators agree under the cyclotomic KLR
action.

Transport the rule to upper labels. The sign automorphism sends each
transposition to its negative, hence `X_j` to `−X_j`, so the sign twist
intertwines residue induction and restriction at `i` with those at `−i`.
With `D^μ ≅ D_(μ′) ⊗ sgn` it follows that the socle of the
`i`-restriction of `D^μ` is `D^ν` with `ν′ = ẽ_(−i)(μ′)`. By
FockSpaceCrystals Layer 2 this is the conjugate crystal on `p`-regular
partitions, which reads the `i`-nodes from top to bottom, cancels an
addable node against the next removable node below it, and removes the
lowest surviving removable node. A residue path from the empty partition
names the same simple in both crystals.

For a partition `λ`, write `wt(λ) = Λ_0 − Σ_i (# i-nodes of λ) α_i`
in the full affine weight lattice, retaining the null root `δ = Σ_i α_i`.
If `κ` is the `p`-core and `w = (|λ| − |κ|)/p` is the integer block
weight, prove `wt(λ) = wt(κ) − wδ`: the contents of a rim `p`-hook
are consecutive, so it contains one node of each residue. Thus adding
a rim `p`-hook at fixed core increases the block weight by one and
lowers the affine weight by `δ`. Prove that the residue functors
respect the block decomposition. *Needs:* SymmetricGroupBlocks Layers 0–2;
BrundanKleshchevIsomorphism Layers 2–4;
TwoKacMoodyAlgebras Layer 4; AbelianKacMoodyCategorifications §1.2 and Layer 2;
FockSpaceCrystals Layers 0–2;
KacMoodyPartII Layer 3.

### Sign twist and the Mullineux involution

For a `p`-regular partition `μ`, choose a good-node path in the
`p`-regular crystal from the empty partition to `μ`, with successive
residues `i₁,…,iₙ`. Prove that `−i₁,…,−iₙ` is a good-node path and that
its endpoint `m(μ)` is independent of the chosen path. Identify this
involution with tensoring by the sign representation:
`D^μ ⊗ sgn ≅ D^{m(μ)}`. Indeed the sign twist intertwines residue
induction and restriction at `i` with those at `−i`, as above. Apply the
branching theorem to the simple heads and socles, starting at the empty
partition. The same argument in the `p`-restricted crystal gives
`D_λ ⊗ sgn ≅ D_ν` with `ν = m(λ′)′`. Deduce that the upper label of `D_λ`
is `m(λ′)`, the bijection left open in SymmetricGroupBlocks §1.5.

**Checks.** At `p = 2` sign is trivial and every label is fixed. At
`p = 3` the path to `(3)` in the `p`-regular crystal has residues
`0,1,2`; its negation ends at `(2,1)`, the sign label from
SymmetricGroupBlocks §1.4. In the `p`-restricted crystal the same two
paths end at `(2,1)` and `(1,1,1)`, the lower labels of the trivial and
the sign module. Reading a vertex of the `p`-restricted crystal as an
upper label would name the trivial module `D^((2,1))`, which is the sign
module.

### Level-one Hecke adjustment matrices

Fix a splitting modular system `(K, O, k)` with `O` a discrete valuation
ring, fraction field of characteristic zero and residue field of
characteristic `p`. Choose `q ∈ O×` such that `Q = q²` is a primitive
`e`th root of unity, `e ≥ 2`, whose reduction `ξ ∈ k×` has quantum
characteristic `e` (the least positive `r` with `1 + ξ + ⋯ + ξ^(r−1) = 0`).
Use the Hecke algebra `Hₙ(q)` of TypeAHeckeAlgebras over `O`, with
`(T_i − q)(T_i + q⁻¹) = 0`, and its two scalar extensions. The elements
`g_i = q T_i` satisfy `(g_i − Q)(g_i + 1) = 0`. In both fibres use its cell
modules and its simples with nonzero cell form, TypeAHeckeAlgebras §§1.2
and 1.4. They are written `S^λ` and `D^λ` there and `S_λ` and `D_λ` here,
with lower labels. Prove that in both fibres the cell form of `λ` is
nonzero exactly when `λ` is `e`-restricted. For `e = p` the reduction of
`Q` is one. Choose `q` with reduction one. The residue algebra is then
`k[𝔖_n]` with `T_i ↦ (i,i+1)`, and its cell modules and simples are the
`S_λ` and `D_λ` of SymmetricGroupBlocks §1.5.

Construct the decomposition map on the ungraded `G₀` by reducing stable
`O`-lattices, and prove independence of the lattice in `G₀`. For
`e`-restricted `ν,μ` define `A_(ν,μ)` as the multiplicity of the
residue-field simple `D_(k,μ)` in the reduction of the characteristic-zero
Hecke simple `D_(K,ν)`. For each fibre `F`, put
`D^F_(λ,μ) = [S_(F,λ) : D_(F,μ)]`. The cellular basis is defined over `O`,
so the cell module over `O` is a lattice which specializes to the cell
modules of both fibres. Applying the decomposition map to its class gives

`D^k_(λ,μ) = Σ_ν D^K_(λ,ν) A_(ν,μ)`, hence `D^k = D^K A`.

Prove that `A` has nonnegative integer entries, diagonal entries one,
and `A_(ν,μ) = 0` unless `μ ⊴ ν` and the labels have the same `e`-core.
For unitriangularity use the square submatrices on `e`-restricted rows:
by cellularity `D^F_(λ,μ) ≠ 0` forces `μ ⊴ λ`, and `D^F_(μ,μ) = 1`. These
also determine `A` uniquely from the two decomposition matrices. At
`ξ = 1`, `D^k_(λ,μ)` is the number `d_(λ′,μ′)` of SymmetricGroupBlocks
§§1.4–1.5.

**Checks.** Take `n = 3`, `e = p = 3`. In row order `(3),(2,1),(1,1,1)`
and simple order `(2,1),(1,1,1)`, both decomposition matrices are
`[[1,0],[1,1],[0,1]]`. Thus `A = I₂` in this example even though both
Hecke fibres are nonsemisimple. Take `n = 5`, `e = p = 2` and the simple
order `(1⁵),(2,1,1,1),(2,2,1)`. The cell module of `(2,2,1)` is simple in
characteristic zero and has the constituents `D_((1⁵))` and `D_((2,2,1))`
in characteristic two. Its row is `(0,0,1)` in `D^K` and `(1,0,1)` in
`D^k`, so `A_((2,2,1),(1⁵)) = 1`, the only nonzero entry of `A` off the
diagonal. With `A` transposed the product would keep the row `(0,0,1)`.

## Layer 1: Scopes and RoCK blocks of symmetric groups

Translate the support-root set `N_μ` and its Scopes hyperplanes
from AffineCategoricalBlocks into abacus inequalities at fixed
`p`-weight. Prove Scopes's bead-move criterion for exact
equivalence of blocks, and identify the RoCK chamber with
Rouquier cores. For blocks in one Scopes chamber, construct the
equivalence on module categories as the corresponding divided-power
induction or restriction; show that it matches the bijection on
simple labels and preserves decomposition numbers after the induced
row and column relabelling. State separately the weaker derived
equivalence for all blocks in the same affine Weyl orbit.
*Needs:* Layer 0; SymmetricGroupBlocks Layers 0–2; AffineCategoricalBlocks Layers 1–3;
TwoKacMoodyAlgebras §3.4.

## Scope and ownership

This roadmap owns residue branching for symmetric groups, its crystal in
both labellings, the Mullineux map, the graded Specht comparisons, the level-one Hecke adjustment matrix, and the specialization of Scopes and RoCK theory.
The classical modular classification and core/defect theorems belong to
SymmetricGroupBlocks. General KLR isomorphisms, categorical actions and
affine chamber theorems remain with their named suppliers.

## Exact supplier contracts

### From SymmetricGroupBlocks

Layers 0–2 supply ordered abaci, cores, modular Specht modules and their
duals, both simple labellings with `D_λ ≅ D^{λ′} ⊗ sgn`, the comparison
with cell modules, decomposition numbers, the additive Jucys–Murphy elements, the core-labelled
primitive block idempotents and their Brauer images.

### From TypeAHeckeAlgebras

§§1.1–1.2 supply the Hecke algebra over a commutative ring, its cellular
basis and cell modules, and §1.4 the cellular simples, for the adjustment
matrices of Layer 0.

### From BrundanKleshchevIsomorphism and KLRAlgebras

BrundanKleshchevIsomorphism Layers 2–4 supply residue idempotents,
the level-one group-algebra comparison, the grading and graded Specht
modules. KLRAlgebras Layer 6 supplies cyclotomic induction and
restriction and its weight decomposition.

### From FockSpaceCrystals, KacMoodyPartII, TwoKacMoodyAlgebras, AbelianKacMoodyCategorifications and AffineCategoricalBlocks

FockSpaceCrystals Layers 0–2 supply the level-one Fock crystal, whose
vertices are the `p`-restricted partitions, and its conjugate on
`p`-regular partitions. KacMoodyPartII Layer 3 supplies `B(Λ_0)`.
TwoKacMoodyAlgebras Layer 4 and AbelianKacMoodyCategorifications §1.2 and Layer 2 supply the
action and the crystal comparison; TwoKacMoodyAlgebras §3.4 supplies the derived reflection
equivalence. AffineCategoricalBlocks
Layers 1–3 supply the exactness criterion and Scopes/RoCK chambers.

### Existing formalizations

Use the existing Tau Ceti `RepresentationTheory/Symmetric/Specht` development.
[Ellis's categorification-lean](https://github.com/apellis/categorification-lean)
provides the comparison conventions: `Algebra/Graded/Module.lean` for
gradings and shifts, `KLR/Induction.lean` for left-module induction, and
the projective `K₀`, finite-dimensional `G₀` and cyclotomic action APIs.
Match these wherever compatible with existing Mathlib/Tau Ceti APIs;
prove explicit comparison maps when the presentations or parameter names
differ. In particular, distinguish its grading parameter `q` from
lie-lean's quantum parameter `v`, and check both directions of each
module-side or duality conversion on generators.
The classical Specht and abacus source comparisons are recorded in
SymmetricGroupBlocks; they do not supply the branching and equivalence targets.
Coordinate any code integration under the repository's porting policy.

## References

- G. James, *The Representation Theory of the Symmetric Groups*,
  Lecture Notes in Math. 682, Springer, 1978.
- G. James and A. Kerber, *The Representation Theory of the
  Symmetric Group*, Addison–Wesley, 1981.
- J. Brundan and A. Kleshchev, *Representation theory of symmetric groups
  and their double covers*, for modular branching and the Mullineux map.
- A. Kleshchev, A. Mathas and A. Ram, *Universal graded Specht modules for
  cyclotomic Hecke algebras*, Proc. London Math. Soc., for row and column
  Specht modules. [Article](https://doi.org/10.1112/plms/pds019)
- G. James, *The decomposition matrices of GLₙ(q) for n ≤ 10*,
  Proc. London Math. Soc. (3) **60** (1990), 225–265, for adjustment matrices.
- R. Dipper and G. James, *Representations of Hecke algebras of general
  linear groups*, Proc. London Math. Soc. (3) **52** (1986), 20–52, for the
  simple modules of Hecke algebras at roots of unity.
- D. Scopes, *Cartan matrices and Morita equivalence for blocks of
  the symmetric groups*, J. Algebra 142 (1991), 441–455.
- J. Chuang and R. Rouquier, *Derived equivalences for symmetric
  groups and sl₂-categorification*, Ann. of Math. 167 (2008), 245–298.
- B. Webster, *RoCK blocks for affine categorical representations*,
  J. Combin. Algebra (2024), arXiv:2301.01613.
