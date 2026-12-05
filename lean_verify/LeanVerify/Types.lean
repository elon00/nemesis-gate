-- Grounded in nemesis-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nemesis_gateUnitCostWei : Nat := 100000
def nemesis_gateMaxCap : Nat := 10000
def nemesis_gateDecimals : Nat := 18
inductive NemesisGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
