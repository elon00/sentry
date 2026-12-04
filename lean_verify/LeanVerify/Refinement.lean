import LeanVerify.Correctness
namespace LeanVerify
def sentryInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sentryMint sentryInit 2 (2 * sentryUnitCostWei)).isSome = true := by decide
example : sentryMint { sentryInit with locked := 2 } 1 sentryUnitCostWei = none := by decide
example : sentryAcceptOwner sentryInit 0 = none := by decide
end LeanVerify
