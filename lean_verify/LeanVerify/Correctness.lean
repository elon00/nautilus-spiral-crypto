import LeanVerify.Security
namespace LeanVerify
theorem nautilus_spiral_crypto_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : nautilus_spiral_cryptoMint st amt val = some st') :
    st'.totalSupply <= nautilus_spiral_cryptoMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold nautilus_spiral_cryptoMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem nautilus_spiral_crypto_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : nautilus_spiral_cryptoMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold nautilus_spiral_cryptoMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
