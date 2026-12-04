-- Grounded in qmoosa-dao-conviction-voting-sdk (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_dao_conviction_voting_sdkUnitCostWei : Nat := 100000
def qmoosa_dao_conviction_voting_sdkMaxCap : Nat := 10000
def qmoosa_dao_conviction_voting_sdkDecimals : Nat := 18
inductive QmoosaDaoConvictionVotingSdkErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
