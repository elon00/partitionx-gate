import LeanVerify.Correctness
namespace LeanVerify
def partitionx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (partitionx_gateMint partitionx_gateInit 2 (2 * partitionx_gateUnitCostWei)).isSome = true := by decide
example : partitionx_gateMint { partitionx_gateInit with locked := 2 } 1 partitionx_gateUnitCostWei = none := by decide
example : partitionx_gateAcceptOwner partitionx_gateInit 0 = none := by decide
end LeanVerify
