import LeanVerify.Correctness
namespace LeanVerify
def breakerx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (breakerx_kitMint breakerx_kitInit 2 (2 * breakerx_kitUnitCostWei)).isSome = true := by decide
example : breakerx_kitMint { breakerx_kitInit with locked := 2 } 1 breakerx_kitUnitCostWei = none := by decide
example : breakerx_kitAcceptOwner breakerx_kitInit 0 = none := by decide
end LeanVerify
