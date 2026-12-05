import LeanVerify.Correctness
namespace LeanVerify
def gossips_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gossips_kitMint gossips_kitInit 2 (2 * gossips_kitUnitCostWei)).isSome = true := by decide
example : gossips_kitMint { gossips_kitInit with locked := 2 } 1 gossips_kitUnitCostWei = none := by decide
example : gossips_kitAcceptOwner gossips_kitInit 0 = none := by decide
end LeanVerify
