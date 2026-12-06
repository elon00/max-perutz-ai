import LeanVerify.Invariants
namespace LeanVerify
theorem max_perutz_ai_curve_price_nonzero (supply : Nat) :
    max_perutz_aiCurvePrice supply > 0 := by
  unfold max_perutz_aiCurvePrice max_perutz_aiInitialPrice
  omega

theorem max_perutz_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : max_perutz_aiDisburse st caller amt = none := by
  simp [max_perutz_aiDisburse, hAuth]

theorem max_perutz_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : max_perutz_aiDisburse st caller amt = none := by
  unfold max_perutz_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
