import LeanVerify.Transitions
namespace LeanVerify
def lensgraph_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lensgraph_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
