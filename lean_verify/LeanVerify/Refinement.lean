import LeanVerify.Correctness
namespace LeanVerify
def eigenmesh_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (eigenmesh_gateMint eigenmesh_gateInit 2 (2 * eigenmesh_gateUnitCostWei)).isSome = true := by decide
example : eigenmesh_gateMint { eigenmesh_gateInit with locked := 2 } 1 eigenmesh_gateUnitCostWei = none := by decide
example : eigenmesh_gateAcceptOwner eigenmesh_gateInit 0 = none := by decide
end LeanVerify
