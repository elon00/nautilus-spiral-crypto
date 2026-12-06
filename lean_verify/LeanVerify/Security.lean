import LeanVerify.Invariants
namespace LeanVerify
theorem nautilus_spiral_crypto_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nautilus_spiral_cryptoMint st amt val = none := by
  simp [nautilus_spiral_cryptoMint, hLock]

theorem nautilus_spiral_crypto_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nautilus_spiral_cryptoUnitCostWei) : nautilus_spiral_cryptoMint st amt val = none := by
  unfold nautilus_spiral_cryptoMint
  simp [Nat.not_le_of_lt hUnder]

theorem nautilus_spiral_crypto_zero_owner_rejected (st : ContractState) :
    nautilus_spiral_cryptoAcceptOwner st 0 = none := by
  simp [nautilus_spiral_cryptoAcceptOwner]
end LeanVerify
