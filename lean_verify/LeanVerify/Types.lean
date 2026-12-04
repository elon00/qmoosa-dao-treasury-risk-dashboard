-- Grounded in qmoosa-dao-treasury-risk-dashboard (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_dao_treasury_risk_dashboardUnitCostWei : Nat := 100000
def qmoosa_dao_treasury_risk_dashboardMaxCap : Nat := 10000
def qmoosa_dao_treasury_risk_dashboardDecimals : Nat := 18
inductive QmoosaDaoTreasuryRiskDashboardErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
