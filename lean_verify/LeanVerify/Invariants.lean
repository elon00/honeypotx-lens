import LeanVerify.Transitions
namespace LeanVerify
def honeypotx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= honeypotx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
