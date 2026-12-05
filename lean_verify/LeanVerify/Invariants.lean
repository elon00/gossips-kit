import LeanVerify.Transitions
namespace LeanVerify
def gossips_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gossips_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
