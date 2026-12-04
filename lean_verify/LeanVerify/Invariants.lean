import LeanVerify.Transitions
namespace LeanVerify
def creekSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= creekMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
