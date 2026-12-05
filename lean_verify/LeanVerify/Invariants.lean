import LeanVerify.Transitions
namespace LeanVerify
def bazaarx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bazaarx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
