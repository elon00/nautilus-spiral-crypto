import LeanVerify.Correctness
namespace LeanVerify
def nautilus_spiral_cryptoInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nautilus_spiral_cryptoMint nautilus_spiral_cryptoInit 2 (2 * nautilus_spiral_cryptoUnitCostWei)).isSome = true := by decide
example : nautilus_spiral_cryptoMint { nautilus_spiral_cryptoInit with locked := 2 } 1 nautilus_spiral_cryptoUnitCostWei = none := by decide
example : nautilus_spiral_cryptoAcceptOwner nautilus_spiral_cryptoInit 0 = none := by decide
end LeanVerify
