import LeanVerify.Transitions
namespace LeanVerify
def schwarzschild_radius_jailSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= schwarzschild_radius_jailMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
