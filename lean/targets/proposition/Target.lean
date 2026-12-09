import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Data.Fin.VecNotation

open scoped BigOperators

universe u

/-- An edge carries a self-adjoint involution. -/
structure HossainTwoSquaresTarget.Observable (A : Type*) [Ring A] [StarRing A] where
  val : A
  selfAdjoint : star val = val
  involution : val * val = 1

/-- The four edges of a square in cyclic order. The first and last meet at vertex 0. -/
structure HossainTwoSquaresTarget.Square (A : Type*) [Ring A] [StarRing A] where
  a : HossainTwoSquaresTarget.Observable A
  b : HossainTwoSquaresTarget.Observable A
  c : HossainTwoSquaresTarget.Observable A
  d : HossainTwoSquaresTarget.Observable A
  ab : Commute a.val b.val
  bc : Commute b.val c.val
  cd : Commute c.val d.val
  ad : Commute a.val d.val

/-- The squares 01230 and 04560. The right square's edges are p, q, r, s in the paper. -/
structure HossainTwoSquaresTarget.Realization (A : Type*) [Ring A] [StarRing A] where
  left : HossainTwoSquaresTarget.Square A
  right : HossainTwoSquaresTarget.Square A
  ap : Commute left.a.val right.a.val
  as' : Commute left.a.val right.d.val
  dp : Commute left.d.val right.a.val
  ds : Commute left.d.val right.d.val

/-- The ordered list of context products, starting at the shared vertex. -/
def HossainTwoSquaresTarget.context {A : Type*} [Ring A] [StarRing A]
    (H : HossainTwoSquaresTarget.Realization A) : Fin 7 → A :=
  ![(H.left.a.val * H.left.d.val) * (H.right.a.val * H.right.d.val),
    H.left.a.val * H.left.b.val, H.left.b.val * H.left.c.val, H.left.c.val * H.left.d.val,
    H.right.a.val * H.right.b.val, H.right.b.val * H.right.c.val, H.right.c.val * H.right.d.val]

def HossainTwoSquaresTarget.OddSigning (sign : Fin 7 → ℝ) : Prop :=
  (∀ v, sign v = 1 ∨ sign v = -1) ∧ ∏ v, sign v = -1

/-- The signed expectation of the seven context products. -/
noncomputable def HossainTwoSquaresTarget.score {E : Type u} [NormedAddCommGroup E]
    [InnerProductSpace ℂ E] [CompleteSpace E]
    (H : HossainTwoSquaresTarget.Realization (E →L[ℂ] E))
    (ω : (E →L[ℂ] E) →ₗ[ℂ] ℂ) (sign : Fin 7 → ℝ) : ℝ :=
  ∑ v, sign v * (ω (HossainTwoSquaresTarget.context H v)).re

/-- All scores on complex Hilbert spaces of universe `u`, with positive unital states. -/
def HossainTwoSquaresTarget.scores : Set ℝ :=
  {x | ∃ (E : Type u) (_ : NormedAddCommGroup E) (_ : InnerProductSpace ℂ E)
      (_ : CompleteSpace E) (H : HossainTwoSquaresTarget.Realization (E →L[ℂ] E))
      (ω : (E →L[ℂ] E) →ₗ[ℂ] ℂ) (sign : Fin 7 → ℝ),
    ω 1 = 1 ∧ (∀ T, 0 ≤ (ω (star T * T)).re) ∧
      HossainTwoSquaresTarget.OddSigning sign ∧ HossainTwoSquaresTarget.score H ω sign = x}

/-- The exact quantum value of the arrangement from Proposition S11(c). -/
noncomputable def wishpool_target_prop : Prop :=
  IsGreatest HossainTwoSquaresTarget.scores.{u} (1 + 3 * Real.sqrt 3)
