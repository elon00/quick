import LeanVerify.Transitions
namespace LeanVerify
def quickSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= quickMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
