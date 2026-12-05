import LeanVerify.Transitions
namespace LeanVerify
def devgate_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= devgate_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
