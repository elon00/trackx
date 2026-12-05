import LeanVerify.Correctness
namespace LeanVerify
def trackxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (trackxMint trackxInit 2 (2 * trackxUnitCostWei)).isSome = true := by decide
example : trackxMint { trackxInit with locked := 2 } 1 trackxUnitCostWei = none := by decide
example : trackxAcceptOwner trackxInit 0 = none := by decide
end LeanVerify
