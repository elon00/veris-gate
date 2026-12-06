import LeanVerify.Transitions
namespace LeanVerify
def veris_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= veris_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
