import LeanVerify.Transitions
namespace LeanVerify
def nemesis_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nemesis_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
