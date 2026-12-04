import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_dao_treasury_risk_sdkInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_dao_treasury_risk_sdkMint qmoosa_dao_treasury_risk_sdkInit 2 (2 * qmoosa_dao_treasury_risk_sdkUnitCostWei)).isSome = true := by decide
example : qmoosa_dao_treasury_risk_sdkMint { qmoosa_dao_treasury_risk_sdkInit with locked := 2 } 1 qmoosa_dao_treasury_risk_sdkUnitCostWei = none := by decide
example : qmoosa_dao_treasury_risk_sdkAcceptOwner qmoosa_dao_treasury_risk_sdkInit 0 = none := by decide
end LeanVerify
