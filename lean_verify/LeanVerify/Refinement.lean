import LeanVerify.Correctness
namespace LeanVerify
def hiwayInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hiwayMint hiwayInit 2 (2 * hiwayUnitCostWei)).isSome = true := by decide
example : hiwayMint { hiwayInit with locked := 2 } 1 hiwayUnitCostWei = none := by decide
example : hiwayAcceptOwner hiwayInit 0 = none := by decide
end LeanVerify
