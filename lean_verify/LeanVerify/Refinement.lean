import LeanVerify.Correctness
namespace LeanVerify
def fractionxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fractionxMint fractionxInit 2 (2 * fractionxUnitCostWei)).isSome = true := by decide
example : fractionxMint { fractionxInit with locked := 2 } 1 fractionxUnitCostWei = none := by decide
example : fractionxAcceptOwner fractionxInit 0 = none := by decide
end LeanVerify
