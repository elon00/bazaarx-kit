import LeanVerify.Correctness
namespace LeanVerify
def bazaarx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bazaarx_kitMint bazaarx_kitInit 2 (2 * bazaarx_kitUnitCostWei)).isSome = true := by decide
example : bazaarx_kitMint { bazaarx_kitInit with locked := 2 } 1 bazaarx_kitUnitCostWei = none := by decide
example : bazaarx_kitAcceptOwner bazaarx_kitInit 0 = none := by decide
end LeanVerify
