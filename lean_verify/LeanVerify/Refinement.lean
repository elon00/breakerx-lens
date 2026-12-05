import LeanVerify.Correctness
namespace LeanVerify
def breakerx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (breakerx_lensMint breakerx_lensInit 2 (2 * breakerx_lensUnitCostWei)).isSome = true := by decide
example : breakerx_lensMint { breakerx_lensInit with locked := 2 } 1 breakerx_lensUnitCostWei = none := by decide
example : breakerx_lensAcceptOwner breakerx_lensInit 0 = none := by decide
end LeanVerify
