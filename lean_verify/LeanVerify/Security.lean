import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_dao_treasury_risk_sdk_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_dao_treasury_risk_sdkMint st amt val = none := by
  simp [qmoosa_dao_treasury_risk_sdkMint, hLock]

theorem qmoosa_dao_treasury_risk_sdk_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_dao_treasury_risk_sdkUnitCostWei) : qmoosa_dao_treasury_risk_sdkMint st amt val = none := by
  unfold qmoosa_dao_treasury_risk_sdkMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_dao_treasury_risk_sdk_zero_owner_rejected (st : ContractState) :
    qmoosa_dao_treasury_risk_sdkAcceptOwner st 0 = none := by
  simp [qmoosa_dao_treasury_risk_sdkAcceptOwner]
end LeanVerify
