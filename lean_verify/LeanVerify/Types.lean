-- Grounded in devgate-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def devgate_gateUnitCostWei : Nat := 100000
def devgate_gateMaxCap : Nat := 10000
def devgate_gateDecimals : Nat := 18
inductive DevgateGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
