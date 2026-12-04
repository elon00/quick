import LeanVerify.Correctness
namespace LeanVerify
def quickInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (quickMint quickInit 2 (2 * quickUnitCostWei)).isSome = true := by decide
example : quickMint { quickInit with locked := 2 } 1 quickUnitCostWei = none := by decide
example : quickAcceptOwner quickInit 0 = none := by decide
end LeanVerify
