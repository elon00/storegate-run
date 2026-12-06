import LeanVerify.Correctness
namespace LeanVerify
def storegate_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (storegate_runMint storegate_runInit 2 (2 * storegate_runUnitCostWei)).isSome = true := by decide
example : storegate_runMint { storegate_runInit with locked := 2 } 1 storegate_runUnitCostWei = none := by decide
example : storegate_runAcceptOwner storegate_runInit 0 = none := by decide
end LeanVerify
