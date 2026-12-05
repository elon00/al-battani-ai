import LeanVerify.Invariants
namespace LeanVerify
theorem al_battani_ai_curve_price_nonzero (supply : Nat) :
    al_battani_aiCurvePrice supply > 0 := by
  unfold al_battani_aiCurvePrice al_battani_aiInitialPrice
  omega

theorem al_battani_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : al_battani_aiDisburse st caller amt = none := by
  simp [al_battani_aiDisburse, hAuth]

theorem al_battani_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : al_battani_aiDisburse st caller amt = none := by
  unfold al_battani_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
