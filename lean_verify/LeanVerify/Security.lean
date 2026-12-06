import LeanVerify.Invariants
namespace LeanVerify
theorem hummingbird_quantum_frequency_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hummingbird_quantum_frequencyMint st amt val = none := by
  simp [hummingbird_quantum_frequencyMint, hLock]

theorem hummingbird_quantum_frequency_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hummingbird_quantum_frequencyUnitCostWei) : hummingbird_quantum_frequencyMint st amt val = none := by
  unfold hummingbird_quantum_frequencyMint
  simp [Nat.not_le_of_lt hUnder]

theorem hummingbird_quantum_frequency_zero_owner_rejected (st : ContractState) :
    hummingbird_quantum_frequencyAcceptOwner st 0 = none := by
  simp [hummingbird_quantum_frequencyAcceptOwner]
end LeanVerify
