import LeanVerify.State
namespace LeanVerify
def qmoosa_dao_treasury_risk_sdkMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * qmoosa_dao_treasury_risk_sdkUnitCostWei then none
  else if st.totalSupply + amount > qmoosa_dao_treasury_risk_sdkMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def qmoosa_dao_treasury_risk_sdkAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
