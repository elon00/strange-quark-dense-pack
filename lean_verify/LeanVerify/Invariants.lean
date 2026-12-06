import LeanVerify.Transitions
namespace LeanVerify
def strange_quark_dense_packSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= strange_quark_dense_packMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
