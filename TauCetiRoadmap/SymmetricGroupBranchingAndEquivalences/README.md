# Roadmap: symmetric-group branching and block equivalences

**Summary.** Over a splitting field of prime characteristic `p`, residue
induction and restriction for symmetric groups give the level-one affine
type-A crystal on `p`-regular partitions. This roadmap identifies these
functors with the cyclotomic KLR action and transports its grading to
classical Specht modules. It factors the level-one Hecke decomposition matrix
in positive characteristic through its characteristic-zero root-of-unity counterpart.
It specializes the affine Scopes chamber theorem
to exact equivalences of symmetric-group blocks and obtains derived
reflection equivalences for blocks in the same affine Weyl orbit.

SymmetricGroupBlocks supplies the classical modules, core labels and defect
theory. BrundanKleshchevIsomorphism supplies the algebra comparison;
CategoricalKacMoodyActions supplies functors and reflection complexes;
KacMoodyPartII supplies the crystal; AffineCategoricalBlocks supplies the
Scopes and RoCK criteria. Layer 0 builds branching and the comparison;
Layer 1 specializes the block equivalences.

## Conventions

Use SymmetricGroupBlocks' left row Specht modules, `p`-regular simple
labels, node residues `column−row mod p`, and contragredient duality.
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
idempotents. Identify the polytabloid Specht module of SymmetricGroupBlocks Layer 1 with
the underlying ungraded level-one cyclotomic Specht module, specifying
any dual or transpose/sign translation. Transport the grading, and prove
that evaluating graded decomposition multiplicities at `q = 1` recovers
the decomposition numbers of SymmetricGroupBlocks Layer 1.

Prove the modular branching rules for Specht filtrations and for
the socle/head of the corresponding functors on simples. Identify
the resulting good-node crystal on `p`-regular partitions with
`B(Λ_0)` of KacMoodyPartII, and prove that the categorical
`E_i,F_i` and the crystal operators agree under the cyclotomic KLR
action. For a partition `λ`, write `wt(λ) = Λ_0 − Σ_i (# i-nodes of λ) α_i`
in the full affine weight lattice, retaining the null root `δ = Σ_i α_i`.
If `κ` is the `p`-core and `w = (|λ| − |κ|)/p` is the integer block
weight, prove `wt(λ) = wt(κ) − wδ`: the contents of a rim `p`-hook
are consecutive, so it contains one node of each residue. Thus adding
a rim `p`-hook at fixed core increases the block weight by one and
lowers the affine weight by `δ`. Prove that the residue functors
respect the block decomposition. *Needs:* SymmetricGroupBlocks Layers 0–2;
BrundanKleshchevIsomorphism Layers 2–4;
CategoricalKacMoodyActions Layers 3–4; KacMoodyPartII Layer 4.

### Sign twist and the Mullineux involution

For a `p`-regular partition `μ`, choose a good-node path from the empty
partition to `μ`, with successive residues `i₁,…,iₙ`. Prove that
`−i₁,…,−iₙ` is a good-node path and that its endpoint `m(μ)` is
independent of the chosen path. Identify this involution with tensoring
by the sign representation: `D^μ ⊗ sgn ≅ D^{m(μ)}`. Indeed the sign
automorphism sends each transposition to its negative, hence sends
`X_j` to `−X_j`. Show that sign twist intertwines residue induction
and restriction at `i` with those at `−i`, and apply the branching
theorem to the simple heads and socles, starting at the empty partition.

**Checks.** At `p = 2` sign is trivial and every label is fixed. At
`p = 3` the path to `(3)` has residues `0,1,2`; its negation ends at
`(2,1)`, the sign label from SymmetricGroupBlocks §1.4.

### Level-one Hecke adjustment matrices

Fix a splitting modular system `(K, O, k)` with `O` a discrete valuation
ring, fraction field of characteristic zero and residue field of
characteristic `p`. Choose a primitive `e`th root `ζ ∈ O×`, `e ≥ 2`,
whose reduction `ξ ∈ k×` has quantum characteristic `e` (the least
positive `r` with `1 + ξ + ⋯ + ξ^(r−1) = 0`). Use the finite type-A
Hecke algebra with `(T_i − ζ)(T_i + 1) = 0` over `O`, and its two
scalar extensions. In both fibres use left row Specht modules and
`e`-regular simple labels. In particular, taking `e = p` gives `ξ = 1`
and identifies the residue algebra with `k[𝔖_n]` by `T_i ↦ (i,i+1)`.

Construct the decomposition map on the ungraded `G₀` by reducing stable
`O`-lattices, and prove independence of the lattice in `G₀`. Define
`A_(ν,μ)` as the multiplicity of the residue-field simple `D_k^μ` in
the reduction of the characteristic-zero Hecke simple `D_K^ν`.
For each fibre `F`, put `D^F_(λ,μ) = [S_F^λ : D_F^μ]`. Prove that the
integral Specht lattice specializes to these Specht modules on both sides.
Applying the decomposition map to its class gives

`D^k_(λ,μ) = Σ_ν D^K_(λ,ν) A_(ν,μ)`, hence `D^k = D^K A`.

Prove that `A` has nonnegative integer entries, diagonal entries one,
and `A_(ν,μ) = 0` unless `ν ⊴ μ` and the labels have the same `e`-core.
For unitriangularity use the square submatrices on `e`-regular Specht
rows. These also determine `A` uniquely from the two decomposition
matrices. At `ξ = 1`, identify `D^k` with SymmetricGroupBlocks §1.4.

**Check.** Take `n = 3`, `e = p = 3`. In row order `(3),(2,1),(1,1,1)`
and simple order `(3),(2,1)`, compute both decomposition matrices as
`[[1,0],[1,1],[0,1]]`. Thus `A = I₂` in this example even though both
Hecke fibres are nonsemisimple.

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
CategoricalKacMoodyActions Layer 5.

## Scope and ownership

This roadmap owns residue branching for symmetric groups, its crystal and
graded Specht comparisons, the level-one Hecke adjustment matrix, and the specialization of Scopes and RoCK theory.
The classical modular classification and core/defect theorems belong to
SymmetricGroupBlocks. General KLR isomorphisms, categorical actions and
affine chamber theorems remain with their named suppliers.

## Exact supplier contracts

### From SymmetricGroupBlocks

Layers 0–2 supply ordered abaci, cores, modular Specht and simple modules,
decomposition numbers, the additive Jucys–Murphy elements, the core-labelled
primitive block idempotents and their Brauer images.

### From BrundanKleshchevIsomorphism and KLRAlgebras

BrundanKleshchevIsomorphism Layers 2–4 supply residue idempotents,
the level-one group-algebra comparison, the grading and graded Specht
modules. KLRAlgebras Layer 6 supplies cyclotomic induction and
restriction and its weight decomposition.

### From KacMoodyPartII, CategoricalKacMoodyActions and AffineCategoricalBlocks

KacMoodyPartII Layer 4 supplies the level-one Fock crystal.
CategoricalKacMoodyActions Layers 3–5 supply the action, crystal
comparison and derived reflection equivalence. AffineCategoricalBlocks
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
- G. James, *The decomposition matrices of GLₙ(q) for n ≤ 10*,
  Proc. London Math. Soc. (3) **60** (1990), 225–265, for adjustment matrices.
- D. Scopes, *Cartan matrices and Morita equivalence for blocks of
  the symmetric groups*, J. Algebra 142 (1991), 441–455.
- J. Chuang and R. Rouquier, *Derived equivalences for symmetric
  groups and sl₂-categorification*, Ann. of Math. 167 (2008), 245–298.
- B. Webster, *RoCK blocks for affine categorical representations*,
  J. Combin. Algebra (2024), arXiv:2301.01613.
