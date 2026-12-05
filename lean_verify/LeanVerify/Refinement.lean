import LeanVerify.Correctness
namespace LeanVerify
def telematixInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (telematixMint telematixInit 2 (2 * telematixUnitCostWei)).isSome = true := by decide
example : telematixMint { telematixInit with locked := 2 } 1 telematixUnitCostWei = none := by decide
example : telematixAcceptOwner telematixInit 0 = none := by decide
end LeanVerify
