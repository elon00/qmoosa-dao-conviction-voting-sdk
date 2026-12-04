import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_dao_conviction_voting_sdkSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_dao_conviction_voting_sdkMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
