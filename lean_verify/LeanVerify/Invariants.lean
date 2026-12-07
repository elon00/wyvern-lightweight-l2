import LeanVerify.Transitions
namespace LeanVerify
def wyvern_lightweight_l2SupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wyvern_lightweight_l2MaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
