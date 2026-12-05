import LeanVerify.Transitions
namespace LeanVerify
def telematixSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= telematixMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
