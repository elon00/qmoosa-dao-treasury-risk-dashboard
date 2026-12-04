import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_dao_treasury_risk_dashboard_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_dao_treasury_risk_dashboardMint st amt val = none := by
  simp [qmoosa_dao_treasury_risk_dashboardMint, hLock]

theorem qmoosa_dao_treasury_risk_dashboard_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_dao_treasury_risk_dashboardUnitCostWei) : qmoosa_dao_treasury_risk_dashboardMint st amt val = none := by
  unfold qmoosa_dao_treasury_risk_dashboardMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_dao_treasury_risk_dashboard_zero_owner_rejected (st : ContractState) :
    qmoosa_dao_treasury_risk_dashboardAcceptOwner st 0 = none := by
  simp [qmoosa_dao_treasury_risk_dashboardAcceptOwner]
end LeanVerify
