import LeanVerify.Correctness
namespace LeanVerify
def carbongreen_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (carbongreen_runMint carbongreen_runInit 2 (2 * carbongreen_runUnitCostWei)).isSome = true := by decide
example : carbongreen_runMint { carbongreen_runInit with locked := 2 } 1 carbongreen_runUnitCostWei = none := by decide
example : carbongreen_runAcceptOwner carbongreen_runInit 0 = none := by decide
end LeanVerify
