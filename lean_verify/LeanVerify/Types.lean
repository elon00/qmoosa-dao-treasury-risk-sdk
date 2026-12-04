-- Grounded in qmoosa-dao-treasury-risk-sdk (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_dao_treasury_risk_sdkUnitCostWei : Nat := 100000
def qmoosa_dao_treasury_risk_sdkMaxCap : Nat := 10000
def qmoosa_dao_treasury_risk_sdkDecimals : Nat := 18
inductive QmoosaDaoTreasuryRiskSdkErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
