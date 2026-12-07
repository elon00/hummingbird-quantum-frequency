import LeanVerify.Security
namespace LeanVerify
theorem hummingbird_quantum_frequency_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : hummingbird_quantum_frequencyMint st amt val = some st') :
    st'.totalSupply <= hummingbird_quantum_frequencyMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold hummingbird_quantum_frequencyMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem hummingbird_quantum_frequency_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : hummingbird_quantum_frequencyMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold hummingbird_quantum_frequencyMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
