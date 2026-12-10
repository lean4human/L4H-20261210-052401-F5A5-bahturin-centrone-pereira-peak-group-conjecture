import Mathlib

open scoped MatrixGroups

/-- Degrees of irreducible complex representations. -/
def PeakGroupConjecture31.degreeSet (G : Type) [Group G] : Set ℕ :=
  {d | ∃ V : FDRep ℂ G, CategoryTheory.Simple V ∧ Module.finrank ℂ V = d}

/-- The degree set has a greatest element in the divisibility order. -/
def PeakGroupConjecture31.IsPeak (G : Type) [Group G] : Prop :=
  ∃ d ∈ PeakGroupConjecture31.degreeSet G,
    ∀ e ∈ PeakGroupConjecture31.degreeSet G, e ∣ d

/-- Frobenius complement as in Definition 28. -/
def PeakGroupConjecture31.IsFrobeniusWithComplement (G : Type) [Group G]
    (H : Subgroup G) : Prop :=
  H ≠ ⊥ ∧ H ≠ ⊤ ∧ ∀ g : G, g ∉ H → H ⊓ H.map (MulAut.conj g) = ⊥

/-- The Fitting subgroup of a finite group. -/
def PeakGroupConjecture31.fitting (H : Type) [Group H] [Finite H] : Subgroup H :=
  sSup {N : Subgroup H | N.Normal ∧ Group.IsNilpotent N}

instance PeakGroupConjecture31.fitting_normal (H : Type) [Group H] [Finite H] :
    (PeakGroupConjecture31.fitting H).Normal :=
  Subgroup.sSup_normal _ (fun _ hN => hN.1)

def PeakGroupConjecture31.HasAllowedOrder (T : Type) : Prop :=
  (¬ 2 ∣ Nat.card T) ∧ (¬ 3 ∣ Nat.card T) ∧ (¬ 5 ∣ Nat.card T)

def PeakGroupConjecture31.ComplementCondition (H : Type) [Group H] [Finite H] : Prop :=
  ∃ H0 : Subgroup (H ⧸ PeakGroupConjecture31.fitting H), H0.Normal ∧
    ∃ (T : Type) (_ : Group T) (_ : Finite T),
      Nonempty (H0 ≃* (SL(2, ZMod 5) × T)) ∧
        (∀ (p : ℕ) [Fact p.Prime] (P : Sylow p T), IsCyclic P) ∧
          PeakGroupConjecture31.HasAllowedOrder T

def PeakGroupConjecture31.AlternativeTwo (G : Type) [Group G] [Finite G] : Prop :=
  ∃ H : Subgroup G, PeakGroupConjecture31.IsFrobeniusWithComplement G H ∧
    PeakGroupConjecture31.ComplementCondition H

/-- Bahturin–Centrone–Pereira Conjecture 31 with both alternatives and exclusivity. -/
def wishpool_target_prop : Prop :=
  ∀ (G : Type) [Group G] [Finite G], PeakGroupConjecture31.IsPeak G →
    ((Group.IsSolvable G ∨ PeakGroupConjecture31.AlternativeTwo G) ∧
      ¬ (Group.IsSolvable G ∧ PeakGroupConjecture31.AlternativeTwo G))
