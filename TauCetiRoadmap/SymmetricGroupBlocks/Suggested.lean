module

public import Mathlib.Combinatorics.Enumerative.Partition.Glaisher
public import Mathlib.GroupTheory.PGroup
public import Mathlib.RepresentationTheory.Irreducible
public import TauCeti.Combinatorics.Enumerative.Partition.Dominance
public import TauCeti.Combinatorics.Young.RimHook
public import TauCeti.RepresentationTheory.Symmetric.Specht.Module
public import TauCeti.RingTheory.CompositionSeries.Multiplicity
public import TauCeti.RingTheory.Idempotents.Primitive.Basic

/-!
# Modular representations and blocks of symmetric groups

`README.md` is the definitive roadmap. This file gives suggested forms for selected targets.
An admitted theorem states the work requested in the corresponding layer.
-/

public section

namespace TauCetiRoadmap.SymmetricGroupBlocks

open TauCeti

/-- One step from the outer diagram to the diagram left after removing a rim hook of size `p`. -/
def RemovesHook (p : ℕ) (outer inner : YoungDiagram) : Prop :=
  outer.IsRimHook inner ∧ outer.card = inner.card + p

/-- Iterated removal ends at the irreducible diagram `κ`. The starting diagram is `shape`. -/
def IsCoreOf (p : ℕ) (κ shape : YoungDiagram) : Prop :=
  Relation.ReflTransGen (RemovesHook p) shape κ ∧ ∀ ν, ¬ RemovesHook p κ ν

theorem existsUnique_core (p : ℕ) [Fact p.Prime] (shape : YoungDiagram) :
    ∃! κ, IsCoreOf p κ shape := sorry

/-- Equality of these natural-valued counts compares the full multiset of residues. -/
def residueCount (p : ℕ) (shape : YoungDiagram) (i : ZMod p) : ℕ :=
  (shape.cells.filter fun a ↦ (YoungDiagram.cellContent a : ZMod p) = i).card

theorem residueCount_eq_iff_common_core {p n : ℕ} [Fact p.Prime] (μ ν : n.Partition) :
    residueCount p (.ofPartition μ) = residueCount p (.ofPartition ν) ↔
      ∃ κ, IsCoreOf p κ (.ofPartition μ) ∧ IsCoreOf p κ (.ofPartition ν) := sorry

/-- The basis is specified by its vectors inside the permutation module. -/
theorem exists_standardPolytabloidBasis (R : Type*) [CommRing R] (shape : YoungDiagram) :
    ∃ b : Module.Basis (StandardYoungTableau shape) R
          (spechtSubrepresentation (R := R) shape).toSubmodule,
      ∀ t, (b t).val = YoungTableau.polytabloid (R := R) t.toTableau := sorry

/-- Pull the tabloid orthogonal back along the inclusion of the Specht module. -/
noncomputable def formRadical (R : Type*) [CommRing R] {n : ℕ} (μ : n.Partition) :
    Subrepresentation (spechtModule (R := R) μ).ρ :=
  let S := spechtSubrepresentation (R := R) (YoungDiagram.ofPartition μ)
  let O := orthogonalSubrepresentation S
  { toSubmodule := O.toSubmodule.comap S.toSubmodule.subtype
    apply_mem_toSubmodule g _ hx :=
      O.apply_mem_toSubmodule ((finCongr (YoungDiagram.card_ofPartition μ).symm).permCongrHom g) hx }

/-- Membership can be tested against the tabloid form on every Specht vector. -/
theorem mem_formRadical_iff (R : Type*) [CommRing R] {n : ℕ} (μ : n.Partition)
    (v : spechtModule (R := R) μ) :
    v ∈ formRadical R μ ↔ ∀ w : spechtModule (R := R) μ,
      tabloidForm (R := R) (shapePartition (.ofPartition μ)) w.val v.val = 0 := by
  change v.val ∈ (orthogonalSubrepresentation
    (spechtSubrepresentation (R := R) (.ofPartition μ))).toSubmodule ↔ _
  rw [toSubmodule_orthogonalSubrepresentation, LinearMap.BilinForm.mem_orthogonal_iff]
  exact ⟨fun h w ↦ h w.val w.property, fun h x hx ↦ h ⟨x, hx⟩⟩

section Simples

variable {p n : ℕ} [Fact p.Prime] (k : Type*) [Field k] [CharP k p]

theorem nontrivial_quotient_iff (μ : n.Partition) :
    Nontrivial ((spechtModule (R := k) μ) ⧸ (formRadical k μ).toSubmodule) ↔
      μ ∈ Nat.Partition.countRestricted n p := sorry

theorem irreducible_quotient (μ : n.Partition) (hμ : μ ∈ Nat.Partition.countRestricted n p) :
    (formRadical k μ).quotient.IsIrreducible := sorry

theorem existsUnique_simple_label {V : Type*} [AddCommGroup V] [Module k V]
    (ρ : Representation k (Equiv.Perm (Fin n)) V) (hρ : ρ.IsIrreducible) :
    ∃! μ : ↥(Nat.Partition.countRestricted n p),
      Nonempty (ρ.Equiv (formRadical k μ.val).quotient) := sorry

/-- The row is an arbitrary ordinary label. The column lies in `countRestricted`, so it is
`p`-regular: an upper simple label in the sense of the README. -/
noncomputable def decompositionNumber (ν : n.Partition) (μ : ↥(Nat.Partition.countRestricted n p)) :
    ℕ := by
  let A := MonoidAlgebra k (Equiv.Perm (Fin n))
  let ρ : Representation k (Equiv.Perm (Fin n)) (spechtModule (R := k) ν) :=
    (spechtModule (R := k) ν).ρ
  letI : FiniteDimensional k ρ.asModule := Module.Finite.equiv ρ.asModuleEquiv.symm
  letI : IsNoetherian A ρ.asModule := isNoetherian_of_tower k inferInstance
  letI : IsArtinian A ρ.asModule := isArtinian_of_tower k inferInstance
  exact jordanHolderMultiplicity A ρ.asModule (formRadical k μ.val).quotient.asModule

theorem dominates_of_decompositionNumber_ne_zero (ν : n.Partition)
    (μ : ↥(Nat.Partition.countRestricted n p)) (h : decompositionNumber k ν μ ≠ 0) :
    μ.val.Dominates ν := sorry

theorem decompositionNumber_self (μ : ↥(Nat.Partition.countRestricted n p)) :
    decompositionNumber k μ.val μ = 1 := sorry

end Simples

section Blocks

variable {p n : ℕ} {k : Type*} [Field k]

/-- Position of a block idempotent in the ordinary partition labelling, tested on modular Spechts. -/
def IsCoreBlock (p : ℕ) (κ : YoungDiagram)
    (e : Subalgebra.center k (MonoidAlgebra k (Equiv.Perm (Fin n)))) : Prop := by
  classical
  exact IsPrimitiveIdempotent e ∧ ∀ μ : n.Partition,
    Representation.asAlgebraHom (spechtModule (R := k) μ).ρ e.val =
      if IsCoreOf p κ (.ofPartition μ) then 1 else 0

variable [Fact p.Prime] [CharP k p]

theorem existsUnique_coreBlock (κ : YoungDiagram) (hκ : ∀ ν, ¬ RemovesHook p κ ν)
    (hsize : κ.card ≤ n) (hcong : p ∣ n - κ.card) :
    ∃! e : Subalgebra.center k (MonoidAlgebra k (Equiv.Perm (Fin n))), IsCoreBlock p κ e := sorry

/-- The Brauer projection keeps precisely the coefficients on the centralizer of `Q`. -/
theorem brauerProjection_ne_zero_iff {κ : YoungDiagram}
    {e : Subalgebra.center k (MonoidAlgebra k (Equiv.Perm (Fin n)))} (he : IsCoreBlock p κ e)
    (Q : Subgroup (Equiv.Perm (Fin n))) (hQ : IsPGroup p Q) :
    (∃ c : Subgroup.centralizer (Q : Set (Equiv.Perm (Fin n))), e.val.coeff c.val ≠ 0) ↔
      κ.card ≤ Nat.card {a : Fin n // ∀ g : Q, (g : Equiv.Perm (Fin n)) a = a} := sorry

end Blocks

end TauCetiRoadmap.SymmetricGroupBlocks
