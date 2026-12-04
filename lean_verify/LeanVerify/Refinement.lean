import LeanVerify.Correctness
namespace LeanVerify
def creekInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (creekMint creekInit 2 (2 * creekUnitCostWei)).isSome = true := by decide
example : creekMint { creekInit with locked := 2 } 1 creekUnitCostWei = none := by decide
example : creekAcceptOwner creekInit 0 = none := by decide
end LeanVerify
