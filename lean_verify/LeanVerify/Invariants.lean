import LeanVerify.Transitions
namespace LeanVerify
def poolxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= poolxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
