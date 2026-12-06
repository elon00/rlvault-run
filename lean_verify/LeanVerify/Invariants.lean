import LeanVerify.Transitions
namespace LeanVerify
def rlvault_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rlvault_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
