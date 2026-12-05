import LeanVerify.Correctness
namespace LeanVerify
def honeypotx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (honeypotx_lensMint honeypotx_lensInit 2 (2 * honeypotx_lensUnitCostWei)).isSome = true := by decide
example : honeypotx_lensMint { honeypotx_lensInit with locked := 2 } 1 honeypotx_lensUnitCostWei = none := by decide
example : honeypotx_lensAcceptOwner honeypotx_lensInit 0 = none := by decide
end LeanVerify
