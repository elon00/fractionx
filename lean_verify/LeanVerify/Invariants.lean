import LeanVerify.Transitions
namespace LeanVerify
def fractionxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fractionxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
