# Roadmap: quantum Kac–Moody modules and crystal bases

**Summary.** For a symmetrizable generalized Cartan matrix and a dominant integral weight
`λ`, the generic quantum enveloping algebra has an integrable simple highest-weight module
`L_q(λ)`. Kashiwara's lowering and raising operators preserve a lattice at `q = 0`; its
reduction has a distinguished basis `B(λ)`. The negative half of the algebra has
its own crystal basis `B(∞)`. These colored graphs record weights,
strings and tensor products. This roadmap constructs these lattices and bases, proves their
existence and uniqueness up to the usual normalization at the highest-weight vector, and
identifies `B(λ)` with the Littelmann path crystal of the classical module. It also constructs
the level-one and higher-level type `A` affine Fock crystals through charged partitions, with
the good-node rule. KacMoody supplies the Cartan datum, integrable classical modules and paths.
QuantumEnvelopingAlgebras supplies the generic algebra, its integral form, category `O` and
highest-weight modules. BrundanKleshchevIsomorphism uses charged residues and Fock crystals;
CategoricalKacMoodyActions uses the abstract crystal interface on simple and projective modules.

Layer 0 builds abstract crystals. Layer 1 develops quantum integrable modules and rank-one
string decompositions. Layer 2 constructs crystal lattices and bases. Layer 3 proves tensor,
highest-weight and path comparison theorems. Layer 4 gives the type `A` affine Fock model.

## Conventions

- Use KacMoody's finite index set `I`, root and weight lattices, and row convention
  `a_ij = ⟨α_j,h_i⟩`. The generic parameter is `q` over `ℚ(q)`, with `q_i = q^(d_i)`.
- `A_0` is the subring of `ℚ(q)` regular at `q = 0`. A crystal lattice is an `A_0`-lattice
  in a weight module, stable under Kashiwara operators. Its basis is in `L/qL`, where
  `qL` is the maximal-ideal multiple; it is not a basis of the original module.
- `e_i` and `f_i` on a crystal are partial maps, represented by an option type. Set
  `ε_i, φ_i : B → ℤ ∪ {−∞}` as part of the abstract crystal data, with
  `φ_i(b) = ε_i(b) + ⟨wt(b),h_i⟩` and the usual operator-change axioms.
  Upper seminormality means `ε_i(b) = max{n : e_i^n b is defined}`;
  lower seminormality means `φ_i(b) = max{n : f_i^n b is defined}`.
  Impose both for the finite strings of highest-weight crystals. The crystal
  `B(∞)` is upper seminormal and has infinite lowering strings; its `φ_i`
  is not a lowering-string length and can be negative. The weight-shift
  crystal `T_λ` has one element of weight `λ`, both operators undefined,
  and `ε_i = φ_i = −∞`.
- In type `A_(e−1)^(1)`, `e ≥ 2`, nodes are `(row,column,component)` numbered from one,
  with residue `κ_component + column − row` in `ℤ/eℤ`. For `e = 0` use `ℤ` and the
  infinite type `A` diagram, constructed as the compatible direct limit over finite
  intervals of the KacMoody data; KacMoody itself has a finite index set.
  Order nodes of a fixed residue by increasing charged content
  `κ_component + column − row`, breaking ties by decreasing component index.
  Read them in decreasing order, write `+` for addable and `−` for removable,
  and cancel adjacent `−+` pairs; `f_i` uses the rightmost surviving `+` and
  `e_i` the leftmost surviving `−`. This is the chosen Uglov convention.
  Every Fock and categorical comparison uses this order, or an explicitly
  constructed isomorphism when its source uses a different order.

## Layer 0: abstract crystals

Define abstract crystals for the Cartan datum with weight, partial operators, the functions
`ε_i, φ_i`, and the weight and inverse laws. Develop upper and lower seminormality
separately; also define regularity by restriction to finite-type Levi subdata.
Compare this interface with Tau Ceti's `NormalCrystal`, preserving its
existing tensor and LS-path constructions in the finite-string case.
Give strict morphisms, embeddings, connected components, highest
elements, direct sums and tensor products. Prove the tensor rules, associativity, unit and
compatibility of weights and string functions. Construct the tensor unit, the
weight-shift crystals `T_λ`, and every
finite `i`-string. Relate the abstract interface to KacMoody's path root operators, including
the partial zero convention. *Needs:* KacMoody Layers 0, 5.

**Checks.** The length-two `sl₂` string has weights `2, 0, −2`; the upper endpoint has
`ε = 0`, `φ = 2`. The tensor product of two length-one strings has a length-two component
and a singleton.
For `sl₂`, the element `b_n` of `B(∞)` has weight `−nα`,
`ε(b_n) = n`, `φ(b_n) = −n`, and `f(b_n) = b_(n+1)` for every `n ≥ 0`;
it satisfies the abstract axioms but is not lower seminormal.

## Layer 1: generic quantum modules and strings

Develop type-1 integrable modules in quantum category `O`, weight decompositions,
highest-weight submodules and the quantum `sl₂` restriction at each `i`. Prove complete
reducibility in integrable `O` and classify simple objects by dominant highest weights.
For a vector `u`, prove the unique `i`-string decomposition
`u = Σ_n F_i^(n) u_n` with `E_i u_n = 0`; construct `\widetilde e_i` and
`\widetilde f_i` by changing the divided-power index and prove their inverse and weight laws.
Treat the full weight lattice, including central weights. *Needs:* QuantumEnvelopingAlgebras
Layers 1–4; KacMoody Layers 0, 3–4.

## Layer 2: crystal lattices and the highest-weight basis

Define crystal lattices and crystal bases with their weight decomposition and operator axioms.
Prove that `L(λ)`, generated over `A_0` from a normalized highest-weight vector by lowering
operators, is a free weightwise finite lattice and that the nonzero reductions of all lowering
words form its crystal basis `B(λ)`. Prove independence of the choices of lowering words,
uniqueness of the crystal basis with its fixed highest element, and compatibility with
restriction to Levi subdata. Give the rank-one construction explicitly before the general
grand-loop argument. For the negative half `f`, construct Kashiwara's
skew derivations and the decomposition `f = ⨁_(n≥0) F_i^(n) ker(e'_i)`.
Use this decomposition to define its Kashiwara operators and construct
the `A_0` crystal lattice generated from the unit and its basis `B(∞)`.
Prove the inverse and weight laws and upper seminormality.
For `f → L_q(λ)`, `x ↦ x v_λ`, prove that the induced crystal map
sends each element of `B(∞)` to an element of `B(λ)` or to zero and
restricts to a bijection on the surviving elements. Shift their weights
by `λ`, truncate arrows whose endpoints do not survive, and equip them
with `φ_i = ε_i + ⟨wt,h_i⟩`; prove that this crystal is `B(λ)`.
*Needs:* Layers 0–1;
QuantumEnvelopingAlgebras Layers 1, 4.

**Check.** For `sl₂` and `λ = 2ω`, the three reduced divided-power vectors form one
string, including the middle vector; ordinary powers do not give the specified
divided-power `A_0`-lattice.

## Layer 3: tensor products and paths

Construct the tensor-product crystal lattice in the quantum tensor product and prove its
reduction is the abstract tensor crystal of Layer 0, with the stated coproduct convention.
Prove the highest-weight component theorem, the tensor decomposition rule and the character
equality with the classical integrable module. Construct the unique strict isomorphism
`B(λ) ≅ B_path(λ)` carrying highest elements to highest elements, and prove compatibility
with Levi restriction and tensor-product embeddings. *Needs:* Layers 0–2; KacMoody Layers
5–6; QuantumEnvelopingAlgebras Layers 1–4.

## Layer 4: charged partitions and affine type A

Define multipartitions of level `ℓ`, addable and removable nodes, residues, and reduced
`i`-signatures for a fixed multicharge `κ ∈ ℤ^ℓ`. For `e = 0`, construct the
compatible direct system of finite type `A` crystals over finite intervals and
prove that each fixed multipartition and finite lowering word stabilizes.
Prove the good-node operators satisfy
the normal-crystal axioms on the component of the empty multipartition and identify it
with `B(Σ_a Λ_(κ_a mod e))` for finite `e ≥ 2` and for `e = 0`.
Construct the Fock-space action before identifying the connected component, and prove that
the weight is `Λ − Σ_i (# i-nodes) α_i`. Compare different multicharges with the same
highest weight through crystal isomorphisms, without identifying their literal multipartition
sets. *Needs:* Layers 0–3; KacMoody Layer 0; Mathlib partitions/Young diagrams.

**Checks.** The empty multipartition is highest. At level one, charge zero, the box
`(1,1)` has residue zero. At level two with equal charges there are two addable zero-nodes
at the empty multipartition, but the highest-weight crystal has a single outgoing
zero-arrow; multiplicity appears in the string length, not as two distinct arrows.

## Scope and ownership

This roadmap owns abstract crystals and their seminormality and regularity APIs,
the negative-half crystal,
crystal bases of generic integrable highest-weight modules and the affine
type `A` Fock model. KacMoody owns classical paths;
QuantumEnvelopingAlgebras owns the algebra and its integral forms.
CategoricalKacMoodyActions owns crystals arising from categories and their comparison
with `B(λ)`. BrundanKleshchevIsomorphism owns Hecke and KLR presentations.

## Exact supplier contracts

### From KacMoody

Layers 0 and 2 supply the symmetrizable datum and weights; Layers 3–4 supply classical
integrable highest-weight modules and characters; Layers 5–6 supply path crystals and
their endpoint theorem.

### From QuantumEnvelopingAlgebras

Layers 1–2 supply the generic quantum algebra, coproduct, `O`, Verma modules and character
formula; Layers 3–4 supply divided powers and integral highest-weight lattices.

### From Mathlib

Use `Nat.Partition`, `YoungDiagram`, `Finsupp`, and the existing module and category APIs.
Use Tau Ceti's `RepresentationTheory/Crystal` and `RepresentationTheory/LSPath`
APIs for the existing finite-string and path constructions.

### Existing formalizations

[Alex Ellis's lie-lean](https://github.com/apellis/lie-lean) develops quantum
crystal bases, the grand loop, `B(∞)`, star, tensor rules and path comparisons
in `LieLean/Algebra/QuantumGroup/CrystalBasis`. Compare its root data and
infinity-lattice normalization with the Conventions, proving the required
transport when relating them. Its `RepresentationTheory/Crystal` and
[LeanBridge's crystal interface](https://github.com/CBirkbeck/LeanBridge/blob/main/LeanBridge/ForMathlib/LinearAlgebra/RootSystem/Crystal.lean)
are additional API prior art. Coordinate any integration under the repository's
porting policy and retain Mathlib/Tau Ceti's existing vocabulary.

## References

- M. Kashiwara, *On crystal bases of the q-analogue of universal enveloping algebras*,
  Duke Math. J. 63 (1991), 465–516.
- J. Hong and S.-J. Kang, *Introduction to Quantum Groups and Crystal Bases*,
  Chapters 4–8.
- J. Littelmann, *Paths and root operators in representation theory*, Ann. of Math.
  142 (1995), 499–525.
- S. Ariki, *On the decomposition numbers of the Hecke algebra of G(m,1,n)*,
  J. Math. Kyoto Univ. 36 (1996), 789–808.
