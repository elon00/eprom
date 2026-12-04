import LeanVerify.Transitions
namespace LeanVerify
def epromSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= epromMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
