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
  KacMoodyPartII §0.3. Crystal lattices and crystal bases are those of its §2.2, over `ℚ(v)`
  with `A₀` the ring of rational functions regular at zero.
- In type `A_(e−1)^(1)`, `e ≥ 2`, nodes are `(row,column,component)` numbered from one,
  with residue `κ_component + column − row` in `ℤ/eℤ`. For `e = 0` use `ℤ` and the
  infinite type `A` diagram, constructed as the compatible direct limit over finite
  intervals of the KacMoody data; KacMoody itself has a finite index set.
- Order nodes of a fixed residue by increasing charged content
  `κ_component + column − row`, breaking ties by decreasing component index.
  Read them in decreasing order, write `+` for addable and `−` for removable,
  and cancel adjacent `−+` pairs; `f̃_i` adds the rightmost surviving `+` and
  `ẽ_i` removes the leftmost surviving `−`. This is the chosen Uglov convention.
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
at the empty multipartition, but a single outgoing zero-arrow; the multiplicity appears in the
string length `φ_0 = 2`, not as two distinct arrows.

## Layer 1: the Fock space and the component of the empty multipartition

Construct the Fock-space action of the generic quantum algebra on the `ℚ(v)`-space with basis
the multipartitions of level `ℓ`, using the node order of the Conventions, before identifying
any connected component. Prove that it is integrable, that the `A₀`-span of the multipartitions
with their images at `v = 0` is a crystal basis, and that its crystal is the crystal of Layer 0.
Deduce from the uniqueness of crystal bases that the component of the empty multipartition is
`B(Λ)` with `Λ = Σ_a Λ_(κ_a mod e)`, for finite `e ≥ 2` and for `e = 0`, by the unique
isomorphism carrying the empty multipartition to the highest element. In particular the
good-node operators satisfy the normal-crystal axioms on that component. Compare different
multicharges with the same highest weight through crystal isomorphisms, without identifying
their literal multipartition sets.
*Needs:* Layer 0; KacMoodyPartII Layers 1–3; QuantumEnvelopingAlgebras Layers 1–4.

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
CategoricalKacMoodyActions owns crystals arising from categories and their comparison with
`B(λ)`. BrundanKleshchevIsomorphism owns Hecke and KLR presentations.
SymmetricGroupBranchingAndEquivalences owns the labelling of the simple modules of symmetric
groups by these crystals and the Mullineux map.

## Exact supplier contracts

### From KacMoodyPartII

§0.3 supplies abstract and seminormal crystals and their tensor products. Layer 1 supplies
type-1 integrable modules, the modules `V(λ)` and complete reducibility. §§2.2–2.3 supply
crystal lattices, crystal bases and the tensor product theorem. §§3.2–3.4 supply `B(λ)`, the
uniqueness of crystal bases and normal crystals.

### From KacMoody and QuantumEnvelopingAlgebras

KacMoody Layers 0 and 2 supply the symmetrizable datum and weights, here in affine type `A` and
on finite intervals of the infinite type `A` diagram. QuantumEnvelopingAlgebras Layers 1–4
supply the generic quantum algebra, its coproduct and divided powers.

### From Mathlib

Use `Nat.Partition`, `YoungDiagram` and `Finsupp`. Use Tau Ceti's
`RepresentationTheory/Crystal` API for the existing finite-string constructions.

## References

- K. C. Misra and T. Miwa, *Crystal base for the basic representation of `U_q(ŝl(n))`*,
  Comm. Math. Phys. 134 (1990), 79–88.
- M. Jimbo, K. C. Misra, T. Miwa and M. Okado, *Combinatorics of representations of
  `U_q(ŝl(n))` at `q = 0`*, Comm. Math. Phys. 136 (1991), 543–566.
- D. Uglov, *Canonical bases of higher-level `q`-deformed Fock spaces and Kazhdan–Lusztig
  polynomials*, in Physical Combinatorics, Progr. Math. 191 (2000), 249–299.
- S. Ariki, *On the decomposition numbers of the Hecke algebra of `G(m,1,n)`*,
  J. Math. Kyoto Univ. 36 (1996), 789–808.
