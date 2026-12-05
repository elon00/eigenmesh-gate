import LeanVerify.Transitions
namespace LeanVerify
def eigenmesh_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= eigenmesh_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
