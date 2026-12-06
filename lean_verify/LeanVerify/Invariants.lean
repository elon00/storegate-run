import LeanVerify.Transitions
namespace LeanVerify
def storegate_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= storegate_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
