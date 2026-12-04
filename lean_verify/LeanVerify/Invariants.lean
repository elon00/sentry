import LeanVerify.Transitions
namespace LeanVerify
def sentrySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sentryMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
