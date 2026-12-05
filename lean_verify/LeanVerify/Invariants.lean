import LeanVerify.Transitions
namespace LeanVerify
def partitionx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= partitionx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
