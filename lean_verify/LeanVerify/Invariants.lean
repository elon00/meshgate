import LeanVerify.Transitions
namespace LeanVerify
def meshgateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= meshgateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
