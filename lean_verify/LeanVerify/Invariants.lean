import LeanVerify.Transitions
namespace LeanVerify
def hummingbird_quantum_frequencySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hummingbird_quantum_frequencyMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
