import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_dao_treasury_risk_dashboardInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_dao_treasury_risk_dashboardMint qmoosa_dao_treasury_risk_dashboardInit 2 (2 * qmoosa_dao_treasury_risk_dashboardUnitCostWei)).isSome = true := by decide
example : qmoosa_dao_treasury_risk_dashboardMint { qmoosa_dao_treasury_risk_dashboardInit with locked := 2 } 1 qmoosa_dao_treasury_risk_dashboardUnitCostWei = none := by decide
example : qmoosa_dao_treasury_risk_dashboardAcceptOwner qmoosa_dao_treasury_risk_dashboardInit 0 = none := by decide
end LeanVerify
