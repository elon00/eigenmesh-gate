-- Grounded in eigenmesh-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def eigenmesh_gateUnitCostWei : Nat := 100000
def eigenmesh_gateMaxCap : Nat := 10000
def eigenmesh_gateDecimals : Nat := 18
inductive EigenmeshGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
