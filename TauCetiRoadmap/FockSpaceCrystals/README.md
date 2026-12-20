# Roadmap: Fock space crystals in affine type A

**Summary.** Fix `e ≥ 2` or `e = 0`, a level `ℓ ≥ 1` and a multicharge `κ ∈ ℤ^ℓ`. The
multipartitions of level `ℓ` carry operators `ẽ_i`, `f̃_i` given by a signature rule on the
addable and removable nodes of residue `i`. They form a crystal for the affine type
`A_(e−1)^(1)`, or for the infinite type `A` diagram when `e = 0`. The connected component of the
empty multipartition is the highest-weight crystal `B(Λ)` with `Λ = Σ_a Λ_(κ_a mod e)`. At level
one and charge zero its vertices are the `e`-restricted partitions. This roadmap constructs the
crystal on multipartitions and the Fock space whose crystal basis it is, and identifies that
component.

KacMoodyPartII supplies abstract crystals, crystal bases of integrable modules, their uniqueness
and the crystals `B(λ)`. QuantumEnvelopingAlgebras supplies the generic quantum algebra and
KacMoody the affine Cartan datum. BrundanKleshchevIsomorphism uses the charged residues and this
crystal. SymmetricGroupBranchingAndEquivalences uses the level-one case to label the simple
modules of symmetric groups.

Layer 0 is combinatorial. Layer 1 constructs the Fock space and identifies the component of the
empty multipartition. Layer 2 treats level one.

## Conventions

- Crystals, their string functions `ε_i`, `φ_i`, seminormality and tensor products are those of
  KacMoodyPartII §0.3. Crystal lattices and crystal bases are those of its §2.2: lower crystal
  bases over `ℚ(v)`, with `A₀` the ring of rational functions regular at zero.
- `U` is the algebra of QuantumEnvelopingAlgebras 1.1 for the datum below. It acts through
  Kashiwara's generators `e_i = K_i⁻¹E_i`, `f_i = F_iK_i`, `t_i = K_i` of KacMoodyPartII §0.1,
  with coproduct `Δ(e_i) = e_i ⊗ t_i⁻¹ + 1 ⊗ e_i`, `Δ(f_i) = f_i ⊗ 1 + t_i ⊗ f_i`. Every
  formula for the Fock space is written in these generators.
- In type `A_(e−1)^(1)`, `e ≥ 2`, nodes are `(row,column,component)` numbered from one,
  with residue `κ_component + column − row` in `ℤ/eℤ`. The weight lattice is one that contains
  fundamental weights `Λ_i` (KacMoody 0.3). For `e = 0` use `ℤ` and the
  infinite type `A` diagram, constructed as the compatible direct limit over finite
  intervals of the KacMoody data; KacMoody itself has a finite index set.
- Order nodes of a fixed residue by increasing charged content
  `κ_component + column − row`, breaking ties by decreasing component index.
  Read them in decreasing order, write `+` for addable and `−` for removable,
  and cancel adjacent `−+` pairs; `f̃_i` adds the rightmost surviving `+` and
  `ẽ_i` removes the leftmost surviving `−`. This is the chosen Uglov convention.
  It is the tensor rule of KacMoodyPartII §0.3 for the nodes listed in increasing order,
  an addable node being the highest and a removable node the lowest element of a
  two-element string.
  Every Fock and categorical comparison uses this order, or an explicitly
  constructed isomorphism when its source uses a different order.
- A partition is `e`-restricted when consecutive parts differ by less than `e`, the last
  positive part included, and `e`-regular when no positive part occurs `e` or more times.
  Transposition exchanges the two conditions.

## Layer 0: charged multipartitions and the signature rule

Define multipartitions of level `ℓ`, addable and removable nodes, residues, and reduced
`i`-signatures for a fixed multicharge `κ ∈ ℤ^ℓ`. Define `ẽ_i` and `f̃_i` by the rule of the
Conventions, `ε_i` and `φ_i` as the numbers of surviving `−` and `+`, and the weight
`Λ − Σ_i (# i-nodes) α_i`. Prove that these data form a seminormal crystal. For `e = 0`,
construct the compatible direct system of finite type `A` crystals over finite intervals and
prove that each fixed multipartition and finite lowering word stabilizes.
*Needs:* KacMoodyPartII §0.3; KacMoody Layer 0; Mathlib partitions and Young diagrams.

**Checks.** The empty multipartition is highest. At level one, charge zero, the box
`(1,1)` has residue zero. At level two with equal charges there are two addable zero-nodes
at the empty multipartition, but a single outgoing zero-arrow, which adds the node of the second
component; the multiplicity appears in the string length `φ_0 = 2`, not as two distinct arrows.

## Layer 1: the Fock space and the component of the empty multipartition

For a multipartition `λ` and a residue `i`, let `N_i(λ)` be the number of addable minus the
number of removable `i`-nodes of `λ`. For an `i`-node `n`, let `N_i^<(λ,n)` and `N_i^>(λ,n)` be
the same difference over the `i`-nodes before `n` and after `n` in the increasing order of the
Conventions. On the `ℚ(v)`-space with basis the multipartitions of level `ℓ` define

    t_i λ = v^(N_i(λ)) λ,
    f_i λ = Σ_n v^(N_i^<(λ,n)) (λ ∪ n),     n an addable i-node,
    e_i λ = Σ_n v^(−N_i^>(λ,n)) (λ ∖ n),    n a removable i-node,

and let `K_y` act on `λ` by `v^⟨wt λ, y⟩`. Prove in three steps that these operators define a
`U`-module, before identifying any connected component.

1. Fix `i` and a multipartition. Its addable and removable `i`-nodes can be added and removed
   independently, and the resulting multipartitions span a submodule for `e_i`, `f_i`, `t_i`.
   Prove that it is the tensor product, in increasing node order and for the coproduct of the
   Conventions, of one two-dimensional module for each of these nodes, with basis the state
   without the node and its image under `f_i`. Hence the rank-one relations hold, and the Fock
   space is a sum of finite-dimensional type-1 modules for each rank-one subalgebra.
2. Prove `[e_i, f_j] = 0` for `i ≠ j`. Adding a node of charged content `c` to a component
   raises by one the number of addable minus removable nodes of that component at each of the
   contents `c − 1` and `c + 1`, lowers it by two at `c`, and changes it at no other content.
   Hence `⟨wt λ, h_i⟩ = N_i(λ)`, so `K_(h_i)` is `t_i`. The node order is invariant under adding
   one to every content, so the exponents of the two composites agree term by term.
3. Deduce the quantum Serre relations from steps 1 and 2 (Kashiwara–Miwa–Petersen–Yung,
   Appendix B). Under the adjoint action of the `i`th rank-one subalgebra on the endomorphisms
   of the Fock space, `e_j` is annihilated by `f_i` and has weight `a_ij`. By step 1 and the
   rank-one theory of KacMoodyPartII §1.1 it is annihilated by the power `1 − a_ij` of `e_i`,
   which is the Serre element. The relations in the `f_i` follow in the same way. The relations
   of KacMoodyPartII §0.1 and the Serre presentation of QuantumEnvelopingAlgebras 1.3a then give
   the `U`-module.

Prove that the module lies in `O_int`; every `e_i` lowers the number of nodes. Prove that the
`A₀`-span of the multipartitions, with their images at `v = 0`, is a crystal basis and that its
crystal is the crystal of Layer 0: by step 1 this is the rank-one case of the tensor product
theorem of KacMoodyPartII §2.3.
Deduce from the uniqueness of crystal bases that the component of the empty multipartition is
`B(Λ)` with `Λ = Σ_a Λ_(κ_a mod e)`, for finite `e ≥ 2` and for `e = 0`, by the unique
isomorphism carrying the empty multipartition to the highest element. In particular the
good-node operators satisfy the normal-crystal axioms on that component. Compare different
multicharges with the same highest weight through crystal isomorphisms, without identifying
their literal multipartition sets.
*Needs:* Layer 0; KacMoodyPartII §§0.1–0.2, 1.1, 1.3, 2.1–2.3, 3.2–3.4;
QuantumEnvelopingAlgebras 0.1, 1.1–1.2, 1.3a.

**Checks.** For `e = 2` at level one, `t_1 (1) = v² (1)` and `f_1 (1) = (1,1) + v (2)`, so
`f̃_1 (1) = (1,1)` as in Layer 0. For `e = 3`, `f_2 (2) = (2,1) + v (3)`. For `e = 2` and
`κ = (0,0)`, `f_0 (∅,∅) = (∅,(1)) + v ((1),∅)`. The reversed node order gives
`f_1 (1) = (2) + v (1,1)`; it also defines a module, whose crystal at level one is the conjugate
crystal of Layer 2. The same formulas read for `E_i`, `F_i`, `K_i` also define a module, in which
`f_1 (1) = v² (1,1) + v³ (2)`; there `f̃_1 (1)` vanishes at `v = 0` and the multipartitions are
not a crystal basis.

## Layer 2: level one

Take `ℓ = 1`, charge zero and `e ≥ 2`. Prove that the component of the empty partition consists
of the `e`-restricted partitions. Define the conjugate crystal on partitions: its operators at
`i` read the `i`-nodes from top to bottom, cancel an addable node against the next removable
node below it, add the highest surviving addable node and remove the lowest surviving removable
node. Prove that transposition carries the conjugate operators at `i` to the operators of
Layer 0 at `−i`. Hence the conjugate component of the empty partition consists of the
`e`-regular partitions and is again `B(Λ_0)`, through the diagram automorphism `i ↦ −i`.
A residue sequence from the empty partition thus ends at an `e`-restricted partition in the
crystal of Layer 0 and at an `e`-regular partition in the conjugate crystal. The two endpoints
are transposes of each other only after the residues are negated. *Needs:* Layers 0–1.

**Checks.** For `e = 2` the partition `(1)` has the addable `1`-nodes `(1,2)` and `(2,1)`. Here
`f̃_1 (1) = (1,1)`, and `f̃_1 (1) = (2)` in the conjugate crystal. For `e = 3` the residue
sequence `0,1,2` ends at `(2,1)`, and `(3)` is not a vertex; in the conjugate crystal the same
sequence ends at `(3)`. The sequence `0,2,1` ends at `(1,1,1)`, and at `(2,1)` in the conjugate
crystal.

## Scope and ownership

This roadmap owns the crystals on multipartitions for affine type `A` and for the infinite type
`A` diagram, the Fock spaces behind them, and the level-one comparison of the `e`-restricted and
the `e`-regular realization. KacMoodyPartII owns abstract crystals, crystal bases and `B(λ)`.
AbelianKacMoodyCategorifications owns crystals arising from categories and their comparison with
`B(λ)`. BrundanKleshchevIsomorphism owns Hecke and KLR presentations.
SymmetricGroupBranchingAndEquivalences owns the labelling of the simple modules of symmetric
groups by these crystals and the Mullineux map.

## Exact supplier contracts

### From KacMoodyPartII

§§0.1–0.3 supply Kashiwara's generators with their relations and coproduct, the ring `A₀`, and
abstract and seminormal crystals with their tensor products. Layer 1 supplies type-1 integrable
modules, `O_int`, the rank-one string decomposition, the modules `V(λ)` and complete
reducibility. §§2.1–2.3 supply Kashiwara operators, crystal lattices, crystal bases and the
tensor product theorem. §§3.2–3.4 supply `B(λ)`, the uniqueness of crystal bases and normal
crystals.

### From KacMoody and QuantumEnvelopingAlgebras

KacMoody Layer 0 supplies the symmetrizable datum, its realization and the weight lattice with
fundamental weights (§§0.1–0.3), here in affine type `A` and on finite intervals of the infinite
type `A` diagram. QuantumEnvelopingAlgebras 0.1 supplies the Cartan datum, 1.1–1.2 the generic
algebra `U` with its Hopf structure, and 1.3a the Serre presentation.

### From Mathlib and Tau Ceti

Use Mathlib's `Nat.Partition`, `YoungDiagram` and `Finsupp`. Use Tau Ceti's
`TauCeti.NormalCrystal` (`TauCeti/RepresentationTheory/Crystal/Basic.lean`) for the existing
finite-string constructions.

## References

- K. C. Misra and T. Miwa, *Crystal base for the basic representation of `U_q(ŝl(n))`*,
  Comm. Math. Phys. 134 (1990), 79–88.
- M. Jimbo, K. C. Misra, T. Miwa and M. Okado, *Combinatorics of representations of
  `U_q(ŝl(n))` at `q = 0`*, Comm. Math. Phys. 136 (1991), 543–566.
- M. Kashiwara, T. Miwa, J.-U. H. Petersen and C. M. Yung, *Perfect crystals and `q`-deformed
  Fock spaces*, Selecta Math. (N.S.) 2 (1996), 415–499, Appendix B, for the Serre relations in
  a module that is integrable for every rank-one subalgebra.
- D. Uglov, *Canonical bases of higher-level `q`-deformed Fock spaces and Kazhdan–Lusztig
  polynomials*, in Physical Combinatorics, Progr. Math. 191 (2000), 249–299.
- S. Ariki, *On the decomposition numbers of the Hecke algebra of `G(m,1,n)`*,
  J. Math. Kyoto Univ. 36 (1996), 789–808.
