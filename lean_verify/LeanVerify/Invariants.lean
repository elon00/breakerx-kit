import LeanVerify.Transitions
namespace LeanVerify
def breakerx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= breakerx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
