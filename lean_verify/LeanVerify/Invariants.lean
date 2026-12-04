import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_dao_treasury_risk_sdkSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_dao_treasury_risk_sdkMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
