-- Grounded in partitionx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def partitionx_gateUnitCostWei : Nat := 100000
def partitionx_gateMaxCap : Nat := 10000
def partitionx_gateDecimals : Nat := 18
inductive PartitionxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
