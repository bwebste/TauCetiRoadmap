# Roadmap: Schur algebras and modular Schur–Weyl duality

**Summary.** Let k be a field of characteristic p > 0 and V = kᵈ. The Schur
algebra S = End_{kSₙ}(V^⊗n) acts on tensor space with the place permutations
as its full commutant. For d ≥ n the multilinear weight space defines an
exact functor F from polynomial representations of degree n to kSₙ-modules.
It sends the costandard module ∇(λ) to the row Specht module S^λ, the Weyl
module Δ(λ) to the dual Specht module S_λ, and the simple L(λ) to the simple
D_λ when λ is p-restricted and to zero otherwise. Hence
[∇(λ) : L(μ)] = [S^λ : D_μ] for every p-restricted μ.

SchurWeyl supplies the tensor actions and the ordinary comparison.
IntegralRepresentationsOfGeneralLinearGroups supplies the polynomial and
integral Weyl constructions. SymmetricGroupBlocks supplies the Specht
modules, both simple labellings and the decomposition numbers.

Layer 0 constructs the Schur algebra and its two centralizers. Layer 1
constructs the exact Schur functor. Layer 2 computes it on Weyl,
costandard and simple modules and compares decomposition numbers.

## Conventions

- Tensor space T = V^⊗n carries the right place action
  (v₁ ⊗ ⋯ ⊗ vₙ)σ = v_{σ(1)} ⊗ ⋯ ⊗ v_{σ(n)}, with composition of
  permutations as multiplication. The Schur algebra acts on the left.
- Polynomial highest weights are partitions λ of n with at most d parts,
  padded by zeros. Δ(λ) is the Weyl module with simple head L(λ), and ∇(λ)
  is its contravariant dual under matrix transpose.
- Symmetric-group modules are those of
  [SymmetricGroupBlocks](../SymmetricGroupBlocks/README.md): S^λ is the row
  Specht module, S_λ its contragredient dual, D^μ the head of S^μ for
  p-regular μ, and D_λ the socle of S^λ for p-restricted λ, so that
  D_λ ≅ D^{λ′} ⊗ sgn. A partition is p-restricted when λᵢ − λᵢ₊₁ < p for
  every i.

## Layer 0: Tensor space and its two centralizers

Take d ≥ 1 and n ≥ 0. Put T = V^⊗n, with the right place action
(v₁ ⊗ ⋯ ⊗ vₙ)σ = v_{σ(1)} ⊗ ⋯ ⊗ v_{σ(n)} using composition of
permutations as multiplication. Define S = End_{kSₙ}(T), acting on the
left. Construct the integral orbit basis of this endomorphism algebra by
simultaneous permutation of pairs of basis words. Identify its dual
coalgebra with degree-n coordinate polynomials on d-by-d matrices, by
matching each orbit with the monomial of its matrix of letter-pair counts.
Deduce the equivalence of left S-modules with homogeneous polynomial
representations of degree n in the coalgebra sense, including over finite
fields. For infinite k identify S with the span of the diagonal GL_d(k)
action. Prove that the image of the right place action is the full
commutant of S, recording the opposite algebra for right multiplication.
In the stable range d ≥ n, the orbit of a word of distinct letters affords
the regular representation, so this action is faithful.

## Layer 1: The exact Schur functor

For each composition α of n into d parts, construct the projector onto
words of content α. For d ≥ n take e for α = (1,…,1,0,…,0) with n ones.
Evaluation on the word (1,…,n) identifies eT with the right regular
module. Prove that restriction identifies eSe with End_{kSₙ}(eT), and
that left multiplication identifies the latter with kSₙ. Under this
identification the permutation of the first n basis vectors induces the
usual left action on multilinear vectors. Construct the exact functor
F(M) = eM and its map on finite-dimensional Grothendieck groups.

## Layer 2: Weyl modules, simple labels and decomposition numbers

Use polynomial highest weights labelled by partitions λ of n with at most
d parts, padding by zeros. Write Δ(λ) for the Weyl module with simple
head L(λ), and ∇(λ) for its contravariant dual under matrix transpose.
Identify these with the integral polynomial constructions after base
change. In the range d ≥ n, identify F(∇(λ)) with the left row Specht
module S^λ and F(Δ(λ)) with its contragredient dual S_λ. Give the comparison
on multilinear tableaux. Apply F to the Schur construction
from the tensor product of column exterior powers to the tensor product
of row symmetric powers. On multilinear vectors the source is the signed
column permutation module and the target is the row tabloid module.
Show that the column wedge tensor for a tableau t maps to its polytabloid
with coefficient one on {t}, taking each wedge in top-to-bottom order.
Exactness then identifies the multilinear image with the
[Specht image in §1.1](../SymmetricGroupBlocks/README.md#11-integral-basis-and-coefficient-change).
Check that matrix transpose restricts to inversion on permutation matrices
to obtain the dual statement.

Prove that F(L(λ)) survives exactly when λ is p-restricted, meaning
λᵢ − λᵢ₊₁ < p for every i. For such λ it is a simple submodule of
F(∇(λ)) = S^λ, since L(λ) is the socle of ∇(λ). Identify it with the
lower-label simple D_λ of
[SymmetricGroupBlocks §1.5](../SymmetricGroupBlocks/README.md#15-dual-specht-modules-and-restricted-labels),
the socle of S^λ. In upper labels D_λ ≅ D^{λ′} ⊗ sgn, where λ′ is
p-regular and D^{λ′} is the row Specht form quotient. With the
[Mullineux convention](../SymmetricGroupBranchingAndEquivalences/README.md#sign-twist-and-the-mullineux-involution)
this is D^{m(λ′)}, which is not needed here. By exactness, for each
p-restricted μ prove

    [∇(λ) : L(μ)] = [S^λ : D_μ] = [S^{λ′} : D^{μ′}].

Explain why each surviving simple occurs under exactly one label. This
recovers the symmetric-group decomposition matrix from the indicated
columns of the Schur-algebra matrix.

**Checks.** The multilinear space of the exterior power labelled (1ⁿ)
is the sign line, in agreement with D_(1ⁿ) = D^(n) ⊗ sgn. For n = p and d ≥ p
the simple L(p) is the Frobenius twist of the natural module. Every
weight is p times a coordinate weight, so its multilinear space vanishes.
At n = p = 3 check the dual convention on (2,1): the row Specht module
is the sum-zero plane of the permutation module, with trivial submodule
and sign quotient. Its dual has a sign submodule and trivial quotient.
The simple socle of ∇(2,1) consequently maps to the trivial line, which
is D_(2,1) = D^(3). Without the sign twist the label would be D^(2,1),
the sign line.

## Scope and ownership

This roadmap owns the Schur algebra as the endomorphism algebra of tensor
space in characteristic p, its double centralizer statement, the Schur
functor and the comparison of decomposition numbers. SchurWeyl owns the
ordinary duality, IntegralRepresentationsOfGeneralLinearGroups the Weyl and
Schur constructions, and SymmetricGroupBlocks the modular theory of
symmetric groups. The Mullineux map is not used: the lower labels D_λ name
the surviving simples.

## Exact supplier contracts

### From SchurWeyl

[Layer 8](../RepresentationTheory/SchurWeyl/README.md) supplies the tensor
actions and the ordinary comparison.

### From IntegralRepresentationsOfGeneralLinearGroups

[IntegralRepresentationsOfGeneralLinearGroups](../ShortGRH/IntegralRepresentationsOfGeneralLinearGroups/README.md)
supplies the polynomial and integral Weyl constructions.

### From SymmetricGroupBlocks

[Layer 1](../SymmetricGroupBlocks/README.md) supplies the modules S^λ and
S_λ, the map of §1.1 from the signed column permutation module, both simple
labellings and the decomposition multiplicities.

## References

- J. A. Green, *Polynomial Representations of GLₙ*, for the Schur algebra,
  its idempotent functor and the comparison with symmetric-group modules.
- K. Akin, D. A. Buchsbaum and J. Weyman, *Schur functors and Schur
  complexes*, for integral Schur and Weyl constructions.
- A. Kleshchev and D. Nakano, *On comparing the cohomology of general
  linear and symmetric groups*, Pacific J. Math. **201** (2001), 339–355,
  §2.1, for the images of ∇(λ), Δ(λ) and L(λ) under the Schur functor.
  [Article](https://doi.org/10.2140/pjm.2001.201.339)
