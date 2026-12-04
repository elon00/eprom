import LeanVerify.Correctness
namespace LeanVerify
def epromInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (epromMint epromInit 2 (2 * epromUnitCostWei)).isSome = true := by decide
example : epromMint { epromInit with locked := 2 } 1 epromUnitCostWei = none := by decide
example : epromAcceptOwner epromInit 0 = none := by decide
end LeanVerify
