-- Grounded in veris-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def veris_gateUnitCostWei : Nat := 100000
def veris_gateMaxCap : Nat := 10000
def veris_gateDecimals : Nat := 18
inductive VerisGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
