import LeanVerify.Correctness
namespace LeanVerify
def arenaxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (arenaxMint arenaxInit 2 (2 * arenaxUnitCostWei)).isSome = true := by decide
example : arenaxMint { arenaxInit with locked := 2 } 1 arenaxUnitCostWei = none := by decide
example : arenaxAcceptOwner arenaxInit 0 = none := by decide
end LeanVerify
