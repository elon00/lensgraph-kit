import LeanVerify.Correctness
namespace LeanVerify
def lensgraph_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lensgraph_kitMint lensgraph_kitInit 2 (2 * lensgraph_kitUnitCostWei)).isSome = true := by decide
example : lensgraph_kitMint { lensgraph_kitInit with locked := 2 } 1 lensgraph_kitUnitCostWei = none := by decide
example : lensgraph_kitAcceptOwner lensgraph_kitInit 0 = none := by decide
end LeanVerify
