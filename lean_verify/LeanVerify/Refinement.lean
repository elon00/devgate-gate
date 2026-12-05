import LeanVerify.Correctness
namespace LeanVerify
def devgate_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (devgate_gateMint devgate_gateInit 2 (2 * devgate_gateUnitCostWei)).isSome = true := by decide
example : devgate_gateMint { devgate_gateInit with locked := 2 } 1 devgate_gateUnitCostWei = none := by decide
example : devgate_gateAcceptOwner devgate_gateInit 0 = none := by decide
end LeanVerify
