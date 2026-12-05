import LeanVerify.Transitions
namespace LeanVerify
def breakerx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= breakerx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
