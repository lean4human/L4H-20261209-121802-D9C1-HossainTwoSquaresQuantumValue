-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.QuantumContext.HossainTwoSquares

open D5.S3.QuantumContext

universe u

private theorem twoSquares_scores_eq :
    HossainTwoSquaresTarget.scores.{u} = HossainTwoSquares.quantumScores.{u} := by
  apply Set.ext
  intro x
  constructor
  · rintro ⟨E, _, _, _, H, ω, sign, hω, hpos, hsign, hscore⟩
    let toObservable (O : HossainTwoSquaresTarget.Observable (E →L[ℂ] E)) :
        HossainTwoSquares.Observable (E →L[ℂ] E) :=
      ⟨O.val, O.selfAdjoint, O.involution⟩
    let toSquare (S : HossainTwoSquaresTarget.Square (E →L[ℂ] E)) :
        HossainTwoSquares.Square (E →L[ℂ] E) :=
      ⟨toObservable S.a, toObservable S.b, toObservable S.c, toObservable S.d,
        S.ab, S.bc, S.cd, S.ad⟩
    let realization : HossainTwoSquares.Realization (E →L[ℂ] E) :=
      ⟨toSquare H.left, toSquare H.right, H.ap, H.as', H.dp, H.ds⟩
    exact ⟨E, inferInstance, inferInstance, inferInstance, realization, ω, sign,
      hω, hpos, hsign, hscore⟩
  · rintro ⟨E, _, _, _, H, ω, sign, hω, hpos, hsign, hscore⟩
    let toObservable (O : HossainTwoSquares.Observable (E →L[ℂ] E)) :
        HossainTwoSquaresTarget.Observable (E →L[ℂ] E) :=
      ⟨O.val, O.self_adjoint, O.involution⟩
    let toSquare (S : HossainTwoSquares.Square (E →L[ℂ] E)) :
        HossainTwoSquaresTarget.Square (E →L[ℂ] E) :=
      ⟨toObservable S.a, toObservable S.b, toObservable S.c, toObservable S.d,
        S.ab, S.bc, S.cd, S.ad⟩
    let realization : HossainTwoSquaresTarget.Realization (E →L[ℂ] E) :=
      ⟨toSquare H.left, toSquare H.right, H.aa, H.ad, H.da, H.dd⟩
    exact ⟨E, inferInstance, inferInstance, inferInstance, realization, ω, sign,
      hω, hpos, hsign, hscore⟩

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  rw [twoSquares_scores_eq]
  exact HossainTwoSquares.result
