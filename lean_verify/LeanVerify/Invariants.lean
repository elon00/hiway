import LeanVerify.Transitions
namespace LeanVerify
def hiwaySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hiwayMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
