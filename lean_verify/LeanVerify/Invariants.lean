import LeanVerify.Transitions
namespace LeanVerify
def z3proofSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= z3proofMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
