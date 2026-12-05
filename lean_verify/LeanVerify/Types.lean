-- Grounded in factora-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def factora_gateUnitCostWei : Nat := 100000
def factora_gateMaxCap : Nat := 10000
def factora_gateDecimals : Nat := 18
inductive FactoraGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
