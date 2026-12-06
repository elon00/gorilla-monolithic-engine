import LeanVerify.Transitions
namespace LeanVerify
def gorilla_monolithic_engineSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gorilla_monolithic_engineMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
