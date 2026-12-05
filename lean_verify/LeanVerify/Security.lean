import LeanVerify.Invariants
namespace LeanVerify
theorem frederick_sanger_ai_curve_price_nonzero (supply : Nat) :
    frederick_sanger_aiCurvePrice supply > 0 := by
  unfold frederick_sanger_aiCurvePrice frederick_sanger_aiInitialPrice
  omega

theorem frederick_sanger_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : frederick_sanger_aiDisburse st caller amt = none := by
  simp [frederick_sanger_aiDisburse, hAuth]

theorem frederick_sanger_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : frederick_sanger_aiDisburse st caller amt = none := by
  unfold frederick_sanger_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
