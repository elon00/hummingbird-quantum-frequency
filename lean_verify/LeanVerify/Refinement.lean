import LeanVerify.Correctness
namespace LeanVerify
def hummingbird_quantum_frequencyInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hummingbird_quantum_frequencyMint hummingbird_quantum_frequencyInit 2 (2 * hummingbird_quantum_frequencyUnitCostWei)).isSome = true := by decide
example : hummingbird_quantum_frequencyMint { hummingbird_quantum_frequencyInit with locked := 2 } 1 hummingbird_quantum_frequencyUnitCostWei = none := by decide
example : hummingbird_quantum_frequencyAcceptOwner hummingbird_quantum_frequencyInit 0 = none := by decide
end LeanVerify
