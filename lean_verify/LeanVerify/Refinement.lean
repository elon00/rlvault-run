import LeanVerify.Correctness
namespace LeanVerify
def rlvault_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rlvault_runMint rlvault_runInit 2 (2 * rlvault_runUnitCostWei)).isSome = true := by decide
example : rlvault_runMint { rlvault_runInit with locked := 2 } 1 rlvault_runUnitCostWei = none := by decide
example : rlvault_runAcceptOwner rlvault_runInit 0 = none := by decide
end LeanVerify
