import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_dao_treasury_risk_dashboardSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_dao_treasury_risk_dashboardMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
