import LeanVerify.Invariants
namespace LeanVerify
theorem eric_lander_ai_curve_price_nonzero (supply : Nat) :
    eric_lander_aiCurvePrice supply > 0 := by
  unfold eric_lander_aiCurvePrice eric_lander_aiInitialPrice
  omega

theorem eric_lander_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : eric_lander_aiDisburse st caller amt = none := by
  simp [eric_lander_aiDisburse, hAuth]

theorem eric_lander_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : eric_lander_aiDisburse st caller amt = none := by
  unfold eric_lander_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
