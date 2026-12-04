import LeanVerify.Correctness
namespace LeanVerify
def poolxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (poolxMint poolxInit 2 (2 * poolxUnitCostWei)).isSome = true := by decide
example : poolxMint { poolxInit with locked := 2 } 1 poolxUnitCostWei = none := by decide
example : poolxAcceptOwner poolxInit 0 = none := by decide
end LeanVerify
