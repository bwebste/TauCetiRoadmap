# Roadmap: modular representations and blocks of symmetric groups

**Summary.** Let `k` be any field of prime characteristic `p`. The simple
modules of `k[𝔖_n]` are indexed by partitions of `n` in which each part occurs
fewer than `p` times. For each such partition `μ`, the simple `D^μ` is the
quotient of the row Specht module by the radical of its tabloid form. The
multiplicity of `D^μ` in `S^λ` vanishes unless `μ` dominates `λ`, and is one
on the diagonal. Two Specht modules belong to the same block exactly when
their partitions have the same `p`-core. If the core has size `n−pw`, the
defect groups are the conjugates of a Sylow `p`-subgroup of `𝔖_(pw)`.

SchurWeyl supplies the ordinary Specht representations and their characters.
ModularCharactersAndBlocks supplies Brauer’s count of simples, reduction of
stable lattices and the Brauer homomorphism. GrothendieckEulerForms supplies
the Cartan map and projective/simple pairing. Residue branching and Scopes
equivalences use the actual labelled modules and block idempotents built here.

Layer 0 constructs cores and ordered quotients on the abacus. Layer 1
constructs integral Specht lattices, classifies the modular simples and
identifies the decomposition and Cartan matrices. These two layers can
be developed independently. Layer 2 identifies the blocks by their central
characters and computes the Brauer images of their idempotents.

## Conventions

- Write `A_n(R) = R[Equiv.Perm (Fin n)]`. Use finite-dimensional left modules
  over a field and the equivalence with group representations. Tabloids are
  ordered by row, including rows of equal length. If `b_t` is the signed sum
  of the column group, the row polytabloid is `e_t = b_t {t}`. The group acts
  on the dual by `(g f)(v) = f(g⁻¹v)`. Inversion `g ↦ g⁻¹` extends to the
  anti-involution for translating right actions. With this convention the tower
  uses `A_(n+1) ⊗_(A_n) M` for induction, as in Ellis's left-module convention.
- A partition is a `Nat.Partition n` and its shape is `YoungDiagram.ofPartition λ`.
  Write `λ ⊴ μ` for `Nat.Partition.Dominates μ λ`. A box in row `a`, column `b`
  has integral content `b−a` and residue its image in `ZMod p`. A simple label
  belongs to `Nat.Partition.countRestricted n p`. The cycle types of
  permutations of order prime to `p` have **no part divisible by** `p`.
- `D^λ` denotes the form quotient for every partition and can be zero.
  Decomposition matrices have ordinary labels as rows and nonzero simple
  labels as columns. `G₀` denotes the exact group of finite modules and
  `K₀` the split group of finite projectives.

## Layer 0: abaci, cores and ordered quotients

Take `r` at least the number of nonzero rows. Put beads at the existing
beta numbers `λ_j+r−j` for `1 ≤ j ≤ r`, padding the partition with zeros.
In Lean, row `j−1` has position `YoungDiagram.betaNumber shape r (j−1)`.
Position `i+ph` lies at level `h ≥ 0` on runner `0 ≤ i < p`. Prove that
an occupied position `b ≥ p` with a gap at `b−p` can move to that gap
exactly when the corresponding removable rim hook has size `p`. Use the
native rim-hook and beta-number correspondence in both directions. Sorting
the positions recovers the rows, so this move and its reverse determine the
two diagrams.

Compress each runner with `a_i` beads to the levels `0,…,a_i−1`. Show that
successive moves remove `p` boxes each and that every maximal removal sequence
ends at this same diagram `core_p(λ)`. The number of moves is its **block weight** (or `p`-weight)
`w = (|λ| − |core_p(λ)|)/p`.
When the levels on runner `i` in decreasing order are `h₁,…,h_a`, its quotient
partition has parts `h_j−(a−j)`. Adding one bead replaces the position set
`B` by `{0} ∪ (B+1)` and rotates the runner labels by one. Take `p ∣ r`
for the **ordered** quotient and prove independence under `r ↦ r+p`.
Given a core and a `p`-tuple of partitions, increase `r` by multiples of `p`
until every runner has enough beads, then add the prescribed parts to its
packed levels. Prove both inverse identities and
`|λ| = |core_p(λ)| + p Σ_i |quotient_i(λ)|`.

Let `c_λ(i)` be the **natural number** of boxes of residue `i`. Removing a
`p`-rim hook subtracts one from every residue count. Prove, in integers,
`a_i−r/p = c_λ(i)−c_λ(i+1)` for `p ∣ r`, with cyclic runner indices.
Adding a box of residue `i` moves a bead from runner `i−1` to runner `i`,
which proves the formula starting from the empty diagram. The runner counts
determine the packed diagram. Thus at fixed `n`,
`c_λ = c_μ ↔ core_p(λ) = core_p(μ)`. The admissible block labels are exactly
the cores `κ` with `|κ| ≤ n` and `p ∣ n−|κ|`.

**Checks.** With `p=r=3`, the partition `(4,1)` has positions `6,2,0`,
core `(1,1)` and quotient `((1),∅,∅)`. Increasing to six beads gives the
same ordered quotient. For `p=2`, the partitions `(3)` and `(1,1,1)` have
core `(1)` and weight one, while `(2,1)` has weight zero.

## Layer 1: modular Specht and simple modules

### 1.1 Integral basis and coefficient change

Over any commutative ring `R`, realize the row Specht module as the
image of a map of Young permutation modules. Fix a tableau `t` of shape
`λ`, with column stabilizer `C_t` and row stabilizer `R_t` in `G = 𝔖_n`.
Use the sign character on the column subgroup and the trivial character
on the row subgroup. In the tabloid model of the target the map is

    Ind_{C_t}^G sgn → Ind_{R_t}^G 1 = M^λ_R,
    g ⊗ 1 ↦ g e_t,     e_t = Σ_{c ∈ C_t} sgn(c) {ct}.

Prove well-definedness from `c e_t = sgn(c) e_t`. Its image is exactly
the existing polytabloid subrepresentation: as `g` varies, `g e_t = e_{gt}`
runs over all polytabloids. In partition notation the source is the
signed Young permutation module `M^{λ′}_R ⊗ sgn`. The formula uses
integral coefficients and commutes with scalar extension.

Prove the standard basis theorem integrally. The signed Garnir
shuffle relations straighten every polytabloid with integer coefficients.
In the tabloid expansion of a standard polytabloid its own tabloid has
coefficient one, and the other tabloids are strictly lower in tabloid
dominance. The resulting triangular minor proves independence after every
change of coefficients. Give the basis vectors, their coordinates and the
finite free module structure over each commutative ring `R`. Over a field,
`dim S^λ_R = f^λ`, the number of standard tableaux.

For every ring map `R → T` of commutative rings construct the equivariant
isomorphism `T ⊗_R S^λ_R ≅ S^λ_T` taking `1 ⊗ e_t` to `e_t`. Prove
compatibility with the tabloid inclusions, identity and composite scalar
extensions, and the form for which tabloids are orthonormal. In the standard
basis the Gram matrix is the image of one integral matrix `G^λ`. Taking
`R=ℤ` supplies the lattice used for reduction of the ordinary character.

Inside the complex row Specht module, prove that the sign-isotypic
subspace for the **column stabilizer** `C_t` is the line `ℂ e_t`.
Indeed the column antisymmetrizer `b_t` sends any tabloid vector into
`ℂ e_t` by §1.2, and acts on each column-sign vector by `|C_t|`.
Normalize the generator by requiring coefficient one on the row tabloid
`{t}`. The resulting vector is `e_t`: only the identity in `C_t`
fixes `{t}`. Thus the integral tabloid lattice meets this line in
`ℤ e_t`, and the integral Specht lattice inside its complexification
is exactly `ℤ[𝔖_n] e_t`, by the orbit description above.

### 1.2 The invariant form, radical and quotient

Restrict the tabloid form to `S^λ`. Inside the Specht module its radical is
the kernel of the map to the linear dual. Its image inside `M^λ` is
`S^λ ∩ (S^λ)⊥`. Identify these two submodules equivariantly. Over a field
the quotient `D^λ` has dimension `rank_k G^λ` and receives a nondegenerate
invariant form, hence a contragredient self-duality. For a field extension,
flatness and the finite free basis identify both the radical and its quotient
with their scalar extensions.

Prove James’s submodule theorem over every field. On tabloids the column
antisymmetrizer satisfies `b_t v = ⟨v,e_t⟩ e_t` over every commutative ring,
by cancellation of terms with a repeated row in a column and the signed
orbit formula for the remaining terms. Thus a submodule `U ≤ M^λ` pairs
to zero with all polytabloids or contains a polytabloid and its whole orbit.
When `D^λ ≠ 0`, this makes the radical the unique maximal submodule of
`S^λ` and `D^λ` its simple head. The same argument over every extension
gives absolute simplicity and `End_(k[𝔖_n])(D^λ) = k` for a nonzero quotient.

Prove that `p` equal positive rows force `D^λ = 0`. In the integral pairing
`⟨e_s,e_t⟩`, cyclically permuting those rows acts freely on the tabloids
common to the two expansions. It multiplies both column signs by the same
sign, so each orbit contributes a multiple of `p`. The converse follows
from the count in §1.3.

### 1.3 Dominance, permutation filtrations and the simple labels

For adjacent nonempty rows `d,d+1` and `0 ≤ t < λ_(d+1)`, define the
tabloid homomorphism that sums over choices of `t` entries to leave in row
`d+1` and moves the rest into row `d`. The resulting composition, sorted
into a partition `ν`, strictly dominates `λ`. Identify the permutation
modules before and after sorting by reordering their rows. Prove James’s
kernel intersection theorem over a field, that the common kernel of all
these maps is `S^λ`. It embeds `M^λ/S^λ` in a direct sum of such `M^ν`.
Also construct Young’s Specht filtration of `M^α`. Its sections are indexed
by semistandard tableaux of content `α`, with section `S^λ` for a tableau
of shape `λ`. Thus the number of those sections is the Kostka number
`K_(λ,α)`. This is a filtration by submodules in characteristic `p`.

Give the following dominance induction. The radical of `S^λ` lies in
`(S^λ)⊥ ≅ (M^λ/S^λ)*`, and permutation modules are self-dual. Thus all
constituents of both `M^λ/S^λ` and the radical occur in permutation modules
with strictly dominating labels. Descending induction shows that every
constituent of `M^λ` is one of the nonzero `D^μ` with `λ ⊴ μ`. The only
possible contribution with label `λ` comes from the single quotient `D^λ`.
Taking `M^(1ⁿ)`, the regular module, accounts for every simple.

Over an algebraic closure, Brauer’s count is the number of conjugacy classes
of elements of order prime to `p`. By the cycle-type dictionary and Glaisher’s
theorem this equals the number of partitions in `countRestricted n p`. The
exhaustion just proved and the vanishing for repeated rows imply that all
these labels give nonzero, pairwise nonisomorphic simples. For an arbitrary
`k` of characteristic `p`, use §1.2 under `k → k̄` for nonvanishing and
distinctness, and apply the same exhaustion over `k`. Package the labelled
family for the exhaustive-simple-family API. In particular `k` splits
`𝔖_n`.

### 1.4 Decomposition numbers, projectives and Cartan matrices

For `μ` a simple label put `d_(λ,μ) = [S^λ:D^μ]`. Prove
`d_(λ,μ) ≠ 0 → λ ⊴ μ` and `d_(μ,μ) = 1` by the preceding induction and
distinctness. Extending a composition series preserves these multiplicities
by absolute simplicity. Taking scalar extensions from the prime field proves
independence of `k`. Over a splitting modular system, extending the integral
lattice of §1.1 to its valuation ring and reducing identifies this array
with the supplier’s decomposition matrix. In `G₀` it gives
`[S^λ] = Σ_μ d_(λ,μ)[D^μ]`.

Take projective covers `P^μ → D^μ`. They form the exhaustive family of
indecomposable projectives, up to isomorphism. Prove that
`dim Hom(P^μ,D^ν) = δ_(μ,ν)` and `dim Hom(P^μ,M) = [M:D^μ]` for finite
modules. Brauer reciprocity gives the ordinary character of the lifted
projective as `Σ_λ d_(λ,μ) χ^λ`. With projectives indexing rows, the
Cartan entry is `C_(μ,ν) = [P^μ:D^ν] = Σ_λ d_(λ,μ)d_(λ,ν)`. The native
integer matrix of the Cartan map has entry `[P^μ:D^ν]` in **row ν, column μ**.
Identify it with the transpose in these labels before using the symmetry of
`DᵀD`.

**Checks.** The integral polytabloid for `(1,1)` has self-pairing `2`.
Over `𝔽₂` its form quotient vanishes although the Specht module itself
is the one-dimensional trivial simple. Reduction of the integral zero
radical and the radical of the reduced form differ here. For `n < p`
the decomposition matrix is the identity. For `𝔖₃`, in the row order
`(3),(2,1),(1,1,1)` and column order `(3),(2,1)`, the checks are

| Characteristic | Decomposition matrix | Cartan matrix |
| --- | --- | --- |
| 2 | `[[1,0],[0,1],[1,0]]` | `diag(2,1)` |
| 3 | `[[1,0],[1,1],[0,1]]` | `[[2,1],[1,2]]` |

In characteristic two identify the labelled simples with the native trivial
and standard representations. In characteristic three the sum-zero plane in
the three-point permutation module contains the constant line. Its quotient
is the sign line `D^((2,1))`.

### 1.5 James’s regularization theorem

Number rows and columns from one. The ladders are the level sets of
`r + (p−1)(c−1)`. Define `λʳᵉᵍ` by moving the nodes of each ladder to
its highest available positions (smallest row indices). Prove that the
result is a partition of the same size, is `p`-regular and equals `λ`
when `λ` is already `p`-regular. With the row Specht modules of §1.2,
prove James’s regularization theorem: `d_(λ,λʳᵉᵍ) = 1`, and
`d_(λ,μ) ≠ 0 → λʳᵉᵍ ⊴ μ`. This identifies the least constituent label
in dominance order even when the form quotient of `S^λ` vanishes.

**Check.** At `p = 3` the bottom node of `(1,1,1)` moves from
`(3,1)` to `(1,2)`, giving `(2,1)`. The sign Specht module therefore
has the label `(2,1)`, as in the last row of the §1.4 matrix.

## Layer 2: Nakayama’s theorem and defect groups

### 2.1 Integral central characters

For the letters numbered `1,…,n` put `X_j = Σ_(a<j) (a,j)`, in particular
`X₁ = 0`. Conjugation by `𝔖_(j−1)` permutes the summands, which gives
commutation with the earlier elements. Prove the polynomial identity in
the integral group algebra

```text
Z_n(T) = ∏_(j=1)^n (T + X_j) = Σ_(σ ∈ 𝔖_n) T^(number of cycles of σ) σ .
```

Count fixed points as cycles. The induction inserts the last letter either
as a new cycle or immediately next to one of the preceding letters. Each
coefficient is a sum of conjugacy classes and hence central. Identify the
`X_j` with the additive Jucys–Murphy elements at Hecke parameter one using
their recursion.

Prove that these coefficients generate the **integral** centre. Class sums
are indexed by reduced cycle types, obtained by subtracting one from each
cycle length and deleting zeros. For each occurring type `ρ`, expand the
monomial symmetric polynomial `m_ρ(X₁,…,X_n)`. Its leading class sum is
the class of type `ρ` with coefficient one. The other terms have smaller
transposition length, or equal length and fewer nontrivial cycles. Indeed,
in a minimal transposition factorization the edge graph is a forest.
Factors with the same larger endpoint form a star. Disjoint stars give a
unique factorization of each cycle about its largest letter, and merging
stars gives fewer cycles. This triangular change of basis and the elementary
symmetric generators give the assertion over `ℤ`. Class sums remain a basis
of the centre after arbitrary coefficient change.

On the ordinary row Specht module `S^λ`, prove that `Z_n(T)` acts by
`P_λ(T) = ∏_(b ∈ λ)(T + content(b))`. The transposition class sum acts by
the sum of the box contents. Apply it to `e_t` and read the coefficient
of `{t}`, which counts row transpositions positively and column
transpositions negatively.
The ordinary restriction rule gives a line for each standard tableau along
the subgroup tower. Subtracting consecutive transposition sums on that line
gives the content of the newly added box as the eigenvalue of `X_j`. The
integral lattice in §1.1 transports the polynomial identity to every field.
In characteristic `p`, unique factorization of the monic polynomial
recovers **each multiplicity** `c_λ(i)` as the exponent of `T+i`.

### 2.2 The core idempotents and decomposition linkage

Use the general congruence criterion for ordinary central characters in a
splitting modular system. By §2.1 two labels give the same reduced central
character exactly when their residue multisets agree. Layer 0 identifies this
with equality of cores at fixed degree. This proves Nakayama’s theorem. The
quotient bijection produces a partition of each admissible core and weight.

Construct the primitive central idempotent `e_κ(n)` for each admissible
core. Prove orthogonality, sum one, exhaustiveness and naturality under
relabelling the underlying finite set. Over the fraction field, the lifted
idempotent acts on `S^λ` as the identity for core `κ` and as zero for each
other core. The same holds on the stable lattice over the valuation ring
by inclusion, and then on the modular Specht module by reduction and on
its form quotient. All simples split over `𝔽_p` by Layer 1. The supplier’s
scalar-extension bijection on blocks therefore identifies the idempotents
over `𝔽_p`, the residue field of a splitting system, and any field `k` of
characteristic `p` via their common prime field.

Prove that components of the bipartite graph with edges `d_(λ,μ) ≠ 0`
are the core classes. Each edge lies in one block by the action just
computed. If the graph within a block disconnected, §1.4 would give
zero Hom spaces in both directions between the projective covers in
different components. Splitting the regular module of the block into
the corresponding sums of projectives would then split its endomorphism
algebra as a product, contradicting primitivity of its identity.

### 2.3 Brauer images and defect groups

For a `p`-subgroup `Q` of the permutations of a finite set `Ω`, let
`F = Ω^Q`. Embed permutations of `F` by fixing its complement. Prove the
fixed-set formula of Chuang–Rouquier, Theorem 7.8, in `k[C_(𝔖_Ω)(Q)]`.
Take the idempotent on the right to be zero when the core is inadmissible
for `|F|`.

```text
Br_Q(e_κ(Ω)) = e_κ(F).
```

First take a cyclic group generated by a product of `s` disjoint `p`-cycles.
Its centralizer is `(C_p ≀ 𝔖_s) × 𝔖_F`. Apply the coefficient projection
to `Z_n(T)` and pass to the quotient by the base group `C_p^s`. The image
is `(T^p−T)^s Z_|F|(T)`, supported on the identity of the `𝔖_s` factor.
For a cycle of length `l` in a permutation of the `s` orbits, there are
`p^(l−1)` choices of translations with each prescribed total translation.
Total zero gives `p` cycles on the letters and every nonzero total gives
one. Thus only `l=1` survives in characteristic `p`, contributing `T^p−T`.

The normal base `p`-group acts trivially on every simple centralizer module
`V`. Choose a simple constituent `D^τ` of its restriction to `𝔖_F`. In the
quotient group algebra the displayed coefficient generators act through
the centre of `k[𝔖_F]`. On that constituent their polynomial adds `s` copies
of every residue to the multiset of `τ`. Appending
`sp` boxes to its first row realizes that multiset and preserves its core
(for the empty shape take the single row). By §§2.1–2.2 this computes the
central character on every coefficient generator. Each of the two central
idempotents acts by zero or one on `V`, so comparison on the constituent
suffices. Their equality on all simples gives equality of the idempotents.
For general nontrivial `Q`, choose a central element of order
`p` in `Q`. Projection first to its centralizer and then to `C_(𝔖_Ω)(Q)`
just restricts coefficients twice. On its fixed set the image of `Q` has
smaller order, so induction gives the formula, starting from `Q=1`.

In particular `Br_Q(e_κ(n)) ≠ 0 ↔ |Ω^Q| ≥ |κ|`, since the number of moved
letters is divisible by `p`. Equivalently, `Q` is contained in a conjugate
of a Sylow `p`-subgroup of `𝔖_(pw)` embedded on the first `pw` letters.
Maximality for the Brauer map identifies the defect groups themselves.
Their order is `p^d` with `d = v_p((pw)!) = Σ_(j≥1) ⌊pw/p^j⌋`. Thus weight
zero is equivalent to defect zero. In this case prove that `κ` is
`p`-regular, the quotient `S^κ → D^κ` is an isomorphism, and the action
identifies the block algebra with `End_k(S^κ)`. Its unique simple is
projective.

**Checks.** For `𝔖₃` at `p=2` the core `(1)` has a transposition defect
group and the core `(2,1)` gives a two-by-two matrix algebra. At `p=3`
there is one block with defect group `A₃`. For `𝔖₄` at `p=2` the empty-core
block has weight two and defect group of order **eight**. For `n=0` the
empty partition gives one simple, one block and the trivial defect group.

## Scope and ownership

This roadmap owns modular Specht and decomposition theory, ordered abaci,
the integral symmetric-group centre calculation used for Nakayama’s theorem,
and the block and defect formulas. SchurWeyl owns ordinary characters and
ModularCharactersAndBlocks owns the general block theory. The branching and
block-equivalence roadmap takes the labelled modules, additive elements
`X_j` and projectors from here for categorical branching, the graded
Hecke/KLR comparison and the Scopes and RoCK equivalences.
[Modular Schur–Weyl duality](../ModularSchurWeyl/README.md) uses the row
Specht modules and simple labels of Layer 1 to identify the multilinear
parts of polynomial representations and compare decomposition numbers.

## Exact supplier contracts

### From Mathlib

Use `Nat.Partition.countRestricted` for simple labels and
`Nat.Partition.card_restricted_eq_card_countRestricted` for the count
in §1.3. Use `Representation`, `Subrepresentation.quotient`,
`Representation.IsIrreducible`, `MonoidAlgebra`, the centre as a
`Subalgebra.center`, and `Sylow`. The pinned Tau Ceti predicate
`Nat.Partition.Dominates` has the partial-sum convention of the Mathlib
dominance development.
[Glaisher’s theorem](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Combinatorics/Enumerative/Partition/Glaisher.html)
· [Mathlib dominance PR](https://github.com/leanprover-community/mathlib4/pull/42725)

### From SchurWeyl and the symmetric-group library

Use Layers 0–5 for tableaux, the tabloid form, ordinary simple characters
and the rational standard basis. §7.3 supplies the rim-hook character rule
at a one-cycle, which gives the ordinary restriction rule used in §2.1.
Use `YoungDiagram.cellContent`, `betaNumber`,
`IsRimHook.card_add_betaNumber` and `exists_isRimHook_rimHookRows_eq_Icc`
for Layer 0. Use `TauCeti.partitionEquivConjClasses` for cycle types,
including fixed points. [SchurWeyl](../RepresentationTheory/SchurWeyl/README.md)

Use `TauCeti.spechtModule`, `tabloidForm` and `orthogonalSubrepresentation`.
The form on the Specht module is the restriction along the existing
inclusion, as in `TauCeti.spechtModuleForm`. The integral standard basis and
field-general submodule theorem extend the rational
`TauCeti.spechtModuleStandardBasis` and
`TauCeti.spechtSubrepresentation_le_or_le_orthogonal`. Use
`Representation.IsIrreducible.nonempty_equiv_trivial_or_standard_perm_fin_three`
for the characteristic-two comparison. [Suggested Lean interfaces](Suggested.lean)

### From ModularCharactersAndBlocks

Use §§1.2–1.3 for lattice reduction and lifting block idempotents, §2.2 for
Brauer’s count over an algebraically closed field, §2.4 for the decomposition
map, §3.1 for Brauer reciprocity, and §§0.2 and 4.2 for primitive central
idempotents, central-character congruences and the block partitions. For
§2.3 above use §§6.1–6.2 for projection to centralizer coefficients,
multiplicativity on invariants, scalar extension of blocks over a splitting
field, `IsDefectGroup` and the defect-zero criterion.
The trivial action of a normal `p`-subgroup on simples is §8.1, also applied
to the base group in the wreath product.
[ModularCharactersAndBlocks](../RepresentationTheory/ModularCharactersAndBlocks/README.md)

### From GrothendieckEulerForms

Use Layers 2 and 4 for the exact and projective groups and the Cartan map.
The module-theoretic entries are `TauCeti.jordanHolderMultiplicity`,
`TauCeti.IsProjectiveCover` and `TauCeti.cartanMatrix_apply`.
[GrothendieckEulerForms](../GrothendieckEulerForms/README.md)

### From TypeAHeckeAlgebras

For the normalization comparison in §2.1, specialize the additive recursion
of §1.6 at parameter one. The classical polynomial, centre and block
calculations take place in the group algebra.
[TypeAHeckeAlgebras](../TypeAHeckeAlgebras/README.md)

### Existing formalizations

Ellis’s induction by tensoring on the left and his distinction between
projective and module Grothendieck groups fix the conventions for the
graded comparison downstream. Holman develops ordinary Specht theory.
ZeroFree provides explicit abacus arithmetic and states the literature
inputs to its main results. Coordinate with the authors before integrating
code from these projects. [Ellis](https://github.com/apellis/categorification-lean)
· [SymmetricGroupRep](https://github.com/blake-holman/SymmetricGroupRep)
· [ZeroFree](https://github.com/AxiomMath/ZeroFree)

## References

- G. James, *The Representation Theory of the Symmetric Groups*, LNM 682
  (1978), §§4, 7–8, 10–12 and 17 for the submodule theorem, basis,
  simple labels, composition factors and a Specht series for a permutation
  module. [Book](https://doi.org/10.1007/BFb0067708)
- G. James, *On the decomposition matrices of the symmetric groups. II*,
  J. Algebra **43** (1976), 45–54, for regularization.
- G. James and A. Kerber, *The Representation Theory of the Symmetric
  Group* (1981), pp. 76–78 for the abacus, and Theorem 6.2.39 for the
  defect subgroup.
- G. E. Murphy, *The idempotents of the symmetric group and Nakayama’s
  conjecture*, J. Algebra **81** (1983), 258–265. C. Ryba, *Stable
  centres I: wreath products*, §3, especially Theorem 3.15 for the
  integral centre and residue proof. [Murphy](https://doi.org/10.1016/0021-8693(83)90219-3)
  · [Ryba](https://arxiv.org/abs/2107.03752)
- M. Wildon, *Vertices of Specht modules and blocks of the symmetric
  group*, Theorems 3.3–3.4 and §6 for the classical block and defect
  statements and the hook-length calculation of the order.
  [Article](https://arxiv.org/abs/0907.0811)
- J. Chuang and R. Rouquier, *Derived equivalences for symmetric groups and
  `sl₂`-categorification*, Ann. of Math. **167** (2008), §7.1, Theorem 7.8
  for the Brauer image on the fixed letters. [Article](https://doi.org/10.4007/annals.2008.167.245)
