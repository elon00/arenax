import LeanVerify.Transitions
namespace LeanVerify
def arenaxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= arenaxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
