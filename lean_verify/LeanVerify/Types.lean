-- Grounded in hummingbird-quantum-frequency (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def hummingbird_quantum_frequencyUnitCostWei : Nat := 100000
def hummingbird_quantum_frequencyMaxCap : Nat := 10000
def hummingbird_quantum_frequencyDecimals : Nat := 18
inductive HummingbirdQuantumFrequencyErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
