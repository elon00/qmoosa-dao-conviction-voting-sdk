import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_dao_conviction_voting_sdk_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_dao_conviction_voting_sdkMint st amt val = none := by
  simp [qmoosa_dao_conviction_voting_sdkMint, hLock]

theorem qmoosa_dao_conviction_voting_sdk_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_dao_conviction_voting_sdkUnitCostWei) : qmoosa_dao_conviction_voting_sdkMint st amt val = none := by
  unfold qmoosa_dao_conviction_voting_sdkMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_dao_conviction_voting_sdk_zero_owner_rejected (st : ContractState) :
    qmoosa_dao_conviction_voting_sdkAcceptOwner st 0 = none := by
  simp [qmoosa_dao_conviction_voting_sdkAcceptOwner]
end LeanVerify
