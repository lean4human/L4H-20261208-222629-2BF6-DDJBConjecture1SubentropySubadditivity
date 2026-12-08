import Mathlib.Analysis.Matrix.Order
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

open scoped BigOperators ComplexOrder

universe u v

/-- Subentropy in determinant-integral form, with natural-log normalization. -/
noncomputable def dattaSubentropy {ι : Type*} [Fintype ι] [DecidableEq ι]
    (matrix : Matrix ι ι ℂ) : ℝ :=
  ∫ t in Set.Ioi (0 : ℝ),
    t / (1 + t) - ((Matrix.det (1 + (t⁻¹ : ℝ) • matrix)).re)⁻¹

/-- Datta–Dorlas–Jozsa–Benatti, Conjecture 1 on all finite bipartite density states. -/
def wishpool_target_prop : Prop :=
  ∀ {A : Type u} {B : Type v} [Fintype A] [DecidableEq A]
    [Fintype B] [DecidableEq B] (ρ : Matrix (A × B) (A × B) ℂ),
    ρ.PosSemidef → ρ.trace = 1 →
    dattaSubentropy ρ ≤
      dattaSubentropy (fun a a' : A => ∑ b : B, ρ (a, b) (a', b)) +
      dattaSubentropy (fun b b' : B => ∑ a : A, ρ (a, b) (a, b'))
