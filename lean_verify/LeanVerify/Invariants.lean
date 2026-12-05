import LeanVerify.Transitions
namespace LeanVerify
def factora_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= factora_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
