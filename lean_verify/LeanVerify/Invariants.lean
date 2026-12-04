import LeanVerify.Transitions
namespace LeanVerify
def aetheraSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= aetheraMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
