import LeanVerify.Transitions
namespace LeanVerify
def trackxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= trackxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
