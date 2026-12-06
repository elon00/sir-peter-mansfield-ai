import LeanVerify.Invariants
namespace LeanVerify
theorem sir_peter_mansfield_ai_curve_price_nonzero (supply : Nat) :
    sir_peter_mansfield_aiCurvePrice supply > 0 := by
  unfold sir_peter_mansfield_aiCurvePrice sir_peter_mansfield_aiInitialPrice
  omega

theorem sir_peter_mansfield_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : sir_peter_mansfield_aiDisburse st caller amt = none := by
  simp [sir_peter_mansfield_aiDisburse, hAuth]

theorem sir_peter_mansfield_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : sir_peter_mansfield_aiDisburse st caller amt = none := by
  unfold sir_peter_mansfield_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
